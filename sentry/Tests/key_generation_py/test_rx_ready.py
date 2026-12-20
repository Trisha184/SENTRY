import sys
file1 = open('kul_rx_ready.txt')

all_lines1= file1.readlines()

sys.stdout = open("rx_ready_dec.txt", "w")

for i in range (0,53):
    a1 = (all_lines1[i])
    b1 = "0b" + a1
    c1 = int(b1,2)

    print(c1)