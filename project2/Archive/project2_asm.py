#Noah Tumibay, Sean Bautista
#Pledge: I pledge my honor that I have abided by the Stevens Honor System.

#open up file and set variables
f = open("project2_s.txt", "r")
all_lines = f.readlines()
line_index = 0
outstr = ""
all_outstrs = "v3.0 hex words addressed \n"
num_instructions = 0

#helper function that converts given string into another string containing its binary value
def toBinaryStr(s):
    intVersion = int(s)
    binVersion = bin(intVersion)
    retStr = str(binVersion[2:])
    return retStr

for l in all_lines:
    l = all_lines[line_index].split() #split line into its values

    #opcode for bits 0-1
    if l[0] == "add":
        outstr += "00"
    elif l[0] == "sub":
        outstr += "01"
    elif l[0] == "ldr":
        outstr += "10"
    elif l[0] == "str":
        outstr += "11"
    
    #determine if fourth input is a register or an immediate (bit 2)
    immOrReg = l[3]
    if immOrReg[0] == "x":
        outstr+="1"
        regNum = immOrReg[1] #since we can only have x registers from x0-x3, we only want the next value to translate into binary
        binOutput = toBinaryStr(regNum)
        lengthBin = len(binOutput)

        if lengthBin<2: # if the fourth input is a register, it should take bits 3 and 4, which is why we pad with a 0 in front of the output
            binOutput = "0" + binOutput 
            lengthBin += 1

        while lengthBin<9: #for simplicity sake, when using a register, pad the values after bit 4 with 0's
            binOutput += "0"
            lengthBin +=1

    elif immOrReg[0] != "x":
        outstr+="0"
        binOutput = toBinaryStr(immOrReg)
        lengthBin = len(binOutput)
        while lengthBin<9: #pad 0's before immediate to get proper binary value
            binOutput = "0" + binOutput
            lengthBin +=1 
    
    outstr += binOutput #add whatever we got to outstr

    dst_reg = l[2]
    binDST = toBinaryStr(dst_reg[1])
    lenDST = len(binDST)
    if lenDST<2:
        binDST = "0" + binDST #bits 12-13
    outstr += binDST

    reg1 = l[1]
    binReg1 = toBinaryStr(reg1[1])
    lenReg1 = len(binReg1)
    if lenReg1<2:
        binReg1 = "0" + binReg1 #bits 14-15
    outstr += binReg1
    
    final_output = hex(int(outstr, 2))[2:] #turn our outstr (binary instruction string) into its actual binary value and convert that into hex
    str(final_output) #turn the hexadecimal value into a string
    lenFinal = len(final_output)

    while lenFinal<4:
        final_output = "0" + final_output #if the instruction has less than 4 values, pad with 0's in front
        lenFinal+=1

    if num_instructions % 4 == 0: #if this instruction is the first in a line, it should print out the instruction number (0 indexed) and the instruction value
        line_count = hex(num_instructions)[2:]
        if len(line_count)<2:
            final_output = "0" + line_count + ": " + final_output + " "
        else:
            final_output = line_count +": " + final_output + " "

    elif num_instructions % 4 == 3: # if this instruction is the last in a line, print a new line after
        final_output += "\n"

    else:
        final_output += " "

    #add whatever we got to the total output (all_strs), update values, reset outstr, and go to the next line in the file
    num_instructions+=1
    all_outstrs += final_output
    outstr = ""
    line_index+=1

#once the file is read, pad the rest of the instructions with "0000" formatted
while num_instructions<256:
    outstr = "0000"
    #all of this is formatted the same way as final_output in the for loop, just with "0000" instead of a value for assembly instructions
    if num_instructions % 4 == 0: 
        line_count = hex(num_instructions)[2:]
        if len(line_count)<2:
            outstr = "0" + line_count + ": " + outstr + " "
        else:
            outstr = line_count + ": " + outstr + " "

    elif num_instructions %4 == 3:
        outstr = outstr + "\n"
    else:
        outstr = outstr + " "
    all_outstrs+= outstr
    num_instructions += 1

#close the file and create a new file called image, which will be read into the memory in logisim
f.close()
outFile = open("image", "x")
outFile.writelines(all_outstrs)
outFile.close()

