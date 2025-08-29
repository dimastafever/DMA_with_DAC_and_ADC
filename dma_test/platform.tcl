# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Vivado_Projects\DMA\dma_test\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Vivado_Projects\DMA\dma_test\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {dma_test}\
-hw {C:\Vivado_Projects\DMA\dma.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {C:/Vivado_Projects/DMA}

platform write
platform generate -domains 
platform active {dma_test}
platform generate
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform active {dma_test}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform generate -domains standalone_domain 
platform active {dma_test}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform active {dma_test}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform generate -domains standalone_domain 
platform generate
platform active {dma_test}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform active {dma_test}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform active {dma_test}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform active {dma_test}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
platform active {dma_test}
platform config -updatehw {C:/Vivado_Projects/DMA/dma.xsa}
platform generate -domains 
