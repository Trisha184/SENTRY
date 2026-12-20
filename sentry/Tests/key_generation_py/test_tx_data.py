import sys

file0 = open('kul_tx_data.txt')

all_lines0= file0.readlines()

sys.stdout = open("tx_data_dec.txt", "w")

for i in range (0,53):
    a0 = (all_lines0[i])
    b0 = "0b" + a0
    c0 = int(b0,2)

    print(c0)