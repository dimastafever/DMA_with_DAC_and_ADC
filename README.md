# DMA_with_DAC_and_ADC
Using dma for controling DAC and ADC:  
- Datasheet [DAC11001](https://docs.ampnuts.ru/ti.com.datasheet/DAC11001B/Data_sheet_DAC11001B.PDF)  
- Datasheet [AD7655](https://www.farnell.com/datasheets/2250934.pdf)  
Using vitis sending data:  
uint32_t data_values[3] = {0x01FFFFF0, 0x01FFFFF0, 0x01FFFFF0 };
Reciving data and printing in UART.  
All code is contained in the file helloworld.c.  
## System diagram
![alt text](image.png)