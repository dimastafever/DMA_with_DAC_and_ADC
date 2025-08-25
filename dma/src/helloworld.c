#include "xaxidma.h"

#define DDR_BASE_ADDR  XPAR_PS7_DDR_0_S_AXI_BASEADDR
#define TX_BASE_ADDR   DDR_BASE_ADDR + 0x01000000
#define RX_BASE_ADDR   TX_BASE_ADDR + 0x04000000 // 64M

//Select one or add your own size
//#define data_t         u8
//#define data_t         u16
#define data_t         u32
//#define data_t         u64

// Max when "Width of buffer length register" is 26 bits
#define BYTES          (64*1024*1024-1)
#define SAMPLES        BYTES / sizeof(data_t)

XAxiDma dma;


//Running DMA initialization
int dma_init(int device_id) {
    XAxiDma_Config *cfg;
    int status;

    //Get DMA Configuration
    cfg = XAxiDma_LookupConfig(device_id);
    if (!cfg) {
       xil_printf("No configuration found for AXI DMA with device ID %d\r\n", device_id);
       return XST_FAILURE;
    }
   //Set up DMA Configuration
    status = XAxiDma_CfgInitialize(&dma, cfg);
    if (status != XST_SUCCESS) {
       xil_printf("ERROR: DMA configuration failed\r\n");
       return XST_FAILURE;
    }
    //Check for scatter-gather configuration
    if (! XAxiDma_HasSg(&dma)) {
       xil_printf("INFO: Device configured in Simple Mode.\r\n");
    } else {
       xil_printf("ERROR: Device configured in Scatter Gather Mode.\r\n");
       return XST_FAILURE;
    }
    return XST_SUCCESS;
}

//Running DMA example
/*int dma_example() {
    int i, status, try;
    data_t *tx_buf, *rx_buf;

    tx_buf = (data_t *)TX_BASE_ADDR;
    rx_buf = (data_t *)RX_BASE_ADDR;
   //Write a counter into a buffer and send it trough DMA, try 10 times.
    for (try = 1; try <= 10; try++) {
        xil_printf("Try %d\r\n", try);
        for (i = 0; i < SAMPLES; i++) {
            tx_buf[i] = i+try;
        }
        //Flush Data cache for the given addres range
        Xil_DCacheFlushRange((UINTPTR)tx_buf, BYTES);
        Xil_DCacheFlushRange((UINTPTR)rx_buf, BYTES);
        //Start Simple Data Transmission from MEMORY to FPGA
        status = XAxiDma_SimpleTransfer(&dma,(UINTPTR)tx_buf, BYTES, XAXIDMA_DMA_TO_DEVICE);
        if (status != XST_SUCCESS) {
           xil_printf("DMA TX SimpleTransfer failed\r\n");
           return XST_FAILURE;
        }
        //Start Simple Data Transmission from FPGA to MEMORY
        status = XAxiDma_SimpleTransfer(&dma,(UINTPTR)rx_buf, BYTES, XAXIDMA_DEVICE_TO_DMA);
        if (status != XST_SUCCESS) {
           xil_printf("DMA RX SimpleTransfer failed\r\n");
           return XST_FAILURE;
        }
        //Wait until device is not longer busy
        while ((XAxiDma_Busy(&dma,XAXIDMA_DEVICE_TO_DMA)) || (XAxiDma_Busy(&dma,XAXIDMA_DMA_TO_DEVICE)));
        //Check if rx is equal to tx
        for (i = 0; i < SAMPLES; i++) {
            if (rx_buf[i] != tx_buf[i]) {
               xil_printf("ERROR: mismatch (data %d) between TX(%d) and RX(%d)\r\n", i+1, tx_buf[i], rx_buf[i]);
               return XST_FAILURE;
            }
        }
        xil_printf("Try %d passed\r\n", try);
    }
    return XST_SUCCESS;
}*/
int dma_example() {
    int status, i;
    data_t *tx_buf, *rx_buf;
    int transfer_count = 0;
    uint32_t data_values[3] = { 0x01800000, 0x01FFFFF0, 0x01B00000 };
    int data_index = 0;

    tx_buf = (data_t *)TX_BASE_ADDR;
    rx_buf = (data_t *)RX_BASE_ADDR;

    xil_printf("Starting continuous DMA transfers with rotating data values\r\n");

    while (1) {
        transfer_count++;

        // Fill TX buffer with current data value
        for (i = 0; i < SAMPLES; i++) {
            tx_buf[i] = data_values[data_index];
        }

        data_index = (data_index + 1) % 3;

        // Flush cache for both buffers
        Xil_DCacheFlushRange((UINTPTR)tx_buf, BYTES);
        Xil_DCacheFlushRange((UINTPTR)rx_buf, BYTES);

        // Start transmission to device
        status = XAxiDma_SimpleTransfer(&dma, (UINTPTR)tx_buf, BYTES, XAXIDMA_DMA_TO_DEVICE);
        if (status != XST_SUCCESS) {
            xil_printf("DMA TX Transfer failed\r\n");
            return XST_FAILURE;
        }

        // Start reception from device
        status = XAxiDma_SimpleTransfer(&dma, (UINTPTR)rx_buf, BYTES, XAXIDMA_DEVICE_TO_DMA);
        if (status != XST_SUCCESS) {
            xil_printf("DMA RX Transfer failed\r\n");
            return XST_FAILURE;
        }

        // Wait for both transfers to complete
        while (XAxiDma_Busy(&dma, XAXIDMA_DMA_TO_DEVICE) ||
               XAxiDma_Busy(&dma, XAXIDMA_DEVICE_TO_DMA));

        // Verify received data matches transmitted data
        for (i = 0; i < SAMPLES; i++) {
            if (rx_buf[i] != data_values[(data_index + 2) % 3]) { // Проверяем предыдущее значение
                xil_printf("Data: Data mismatch at index %d: TX=0x%08X, RX=0x%08X\r\n",
                          i, data_values[(data_index + 2) % 3], rx_buf[i]);
  //              return XST_FAILURE;
            }
        }

        if (transfer_count % 10 == 0) {
            xil_printf("Completed %d transfers. Current data value: 0x%08X\r\n",
                      transfer_count, data_values[(data_index + 2) % 3]); // Предыдущее значение
        }

        // Small delay
        for (volatile int delay = 0; delay < 500000; delay++);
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
