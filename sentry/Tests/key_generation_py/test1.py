import sys

file0 = open ('tx_data_dec.txt')
file1 = open('prescale_dec.txt')
file2 = open ('tx_valid_dec.txt')
file3 = open('rx_ready_dec.txt')
file4 = open('rxd_ctl_dec.txt')

all_lines0= file0.readlines()
all_lines1= file1.readlines()
all_lines2= file2.readlines()
all_lines3= file3.readlines()
all_lines4= file4.readlines()
sys.stdout = open("test.txt", "w")

for i in range (0,53):
    quote0 = "accel_write ("
    eachline0 = all_lines0[i]
    eachline0 = eachline0 [:-1]
    quote00 = str (eachline0)
    quote000 = ", TX_DATA_REG );"

    quote1 = "accel_write ("
    eachline1 = all_lines1[i]
    eachline1 = eachline1 [:-1]
    quote11 = str (eachline1)
    quote111 = ", PRESCALE_REG );"

    quote2 = "accel_write ("
    eachline2 = all_lines2[i]
    eachline2 = eachline2[:-1]
    quote22 = str(eachline2)
    quote222 = ", TX_VALID_REG );"

    quote3 = "accel_write ("
    eachline3 = all_lines3[i]
    eachline3 = eachline3[:-1]
    quote33 = str(eachline3)
    quote333 = ", RX_READY_REG );"

    quote4 = "accel_write ("
    eachline4 = all_lines4[i]
    eachline4 = eachline4 [:-1]
    quote44 = str (eachline4)
    quote444 = ", RXD_CTL_REG );"

    quote5 = "accel_write ("
    quote55 = str(i)
    quote555 = ", w_addr_reg );"

    quote6 = "accel_write ("
    quote66 = "1 , w_en_reg );"

    quote7 = "accel_write ("
    quote77 = "0 , w_en_reg );"

    combined0 = "".join([quote0,quote00,quote000])
    combined1 = "".join([quote1,quote11,quote111])
    combined2 = "".join([quote2,quote22,quote222])
    combined3 = "".join([quote3,quote33,quote333])
    combined4 = "".join([quote4,quote44,quote444])
    combined5 = "".join([quote5,quote55,quote555])
    combined6 = "".join([quote6, quote66])
    combined7 = "".join([quote7, quote77])

    print( '    ' + "//-------Write to the" +' '+ str(i) + "th key-------//" + '\n', '\n', combined0, '\n' , combined1 , '\n', combined2,'\n' ,combined3 ,'\n',combined4,'\n', combined5,'\n' , combined6 ,'\n', combined7 , '\n' )

