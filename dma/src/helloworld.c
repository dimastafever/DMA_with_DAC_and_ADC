#include "xaxidma.h"
#include "xil_printf.h"
#include <stdio.h>
#define DDR_BASE_ADDR  XPAR_PS7_DDR_0_S_AXI_BASEADDR
#define TX_BASE_ADDR   DDR_BASE_ADDR + 0x01000000
#define RX_BASE_ADDR   TX_BASE_ADDR + 0x04000000 // 64M


#define data_t         u32

#define BYTES          (64*1024*1024-1)
#define SAMPLES        BYTES / sizeof(data_t) // 16Ms

XAxiDma dma;
int dma_init(int device_id) {
    XAxiDma_Config *cfg;
    int status;

    cfg = XAxiDma_LookupConfig(device_id);
    if (!cfg) {
       xil_printf("No configuration found for AXI DMA with device ID %d\r\n", device_id);
       return XST_FAILURE;
    }
    status = XAxiDma_CfgInitialize(&dma, cfg);
    if (status != XST_SUCCESS) {
       xil_printf("ERROR: DMA configuration failed\r\n");
       return XST_FAILURE;
    }
    if (! XAxiDma_HasSg(&dma)) {
       xil_printf("INFO: Device configured in Simple Mode.\r\n");
    } else {
       xil_printf("ERROR: Device configured in Scatter Gather Mode.\r\n");
       return XST_FAILURE;
    }
    return XST_SUCCESS;
}

int dma_example() {
    int status, i;
    data_t *tx_buf, *rx_buf;
    uint32_t data_values[3] = {0x01FFFFF0, 0x01FFFFF0, 0x01FFFFF0 };//{0x01B00000, 0x01800000, 0x01FFFFF0 };
    int data_index = 0;
    int counter;

    tx_buf = (data_t *)TX_BASE_ADDR;
    rx_buf = (data_t *)RX_BASE_ADDR;

    xil_printf("Starting continuous DMA transfers with rotating data values\r\n");

    while (1) {
        for (i = 0; i < SAMPLES; i++) {
            tx_buf[i] = data_values[data_index];
            if((i % 5) == 0){
            	data_index = (data_index + 1) % 3;
            }

        }
        //data_index = (data_index + 1) % 3;

        Xil_DCacheFlushRange((UINTPTR)tx_buf, BYTES);
        Xil_DCacheFlushRange((UINTPTR)rx_buf, BYTES);

        status = XAxiDma_SimpleTransfer(&dma, (UINTPTR)tx_buf, BYTES, XAXIDMA_DMA_TO_DEVICE);
        if (status != XST_SUCCESS) {
            xil_printf("DMA TX Transfer failed\r\n");
            return XST_FAILURE;
        }

//        while (XAxiDma_Busy(&dma, XAXIDMA_DMA_TO_DEVICE));//
        status = XAxiDma_SimpleTransfer(&dma, (UINTPTR)rx_buf, BYTES, XAXIDMA_DEVICE_TO_DMA);
        if (status != XST_SUCCESS) {
            xil_printf("DMA RX Transfer failed\r\n");
            return XST_FAILURE;
        }
        while (XAxiDma_Busy(&dma, XAXIDMA_DMA_TO_DEVICE));
 //       while( XAxiDma_Busy(&dma, XAXIDMA_DEVICE_TO_DMA));//
        //while (XAxiDma_Busy(&dma, XAXIDMA_DMA_TO_DEVICE) || XAxiDma_Busy(&dma, XAXIDMA_DEVICE_TO_DMA));
        for (volatile int delay = 0; delay < 500000; delay++);
        data_index = 0;
        for (i = 0; i < SAMPLES; i++) {//SAMPLES
			//xil_printf("DATA: Data mismatch at index %d: TX=0x%08X, RX=0x%08X\r\n", i, data_values[(data_index + 2) % 3], rx_buf[i]);
        	xil_printf("0x%08X\r\n", rx_buf[i]);
        	if((i % 5) == 0){
            	data_index = (data_index + 1) % 3;
            	}
        	}

        for (volatile int delay = 0; delay < 50000; delay++);
        counter++;
        if (counter == 20)
        	break;
    }

    return XST_SUCCESS;
}

/*****************************************************************************/
int main() {

    int status;
    xil_printf("* DMA Simple Mode by Polling Example\r\n");
    xil_printf("* Initializing DMA\r\n");

    //Initialize DMA
    status = dma_init(XPAR_AXIDMA_0_DEVICE_ID);
    if (status != XST_SUCCESS) {
       xil_printf("DMA initialization failed\r\n");
       return XST_FAILURE;
    }
    xil_printf("* Playing with DMA\r\n");

    //Running DMA function
    status = dma_example();
    if (status != XST_SUCCESS) {
       xil_printf("* Example Failed\r\n");
       return XST_FAILURE;
    }
    xil_printf("* Example Passed\r\n");
    return XST_SUCCESS;
}
