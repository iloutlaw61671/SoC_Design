#include "xgpio.h"
#include "xparameters.h"

int main()
{
    XGpio gpio;
    u32 value;
    XGpio_Initialize(&gpio, XPAR_AXI_GPIO_0_BASEADDR);

    while(1) {
        XGpio_SetDataDirection(&gpio, 1, 0xFFFFFFFF);
        value = XGpio_DiscreteRead(&gpio, 1);

        XGpio_SetDataDirection(&gpio, 1, 0x00000000);
        XGpio_DiscreteWrite(&gpio, 1, value);
    } 
}
