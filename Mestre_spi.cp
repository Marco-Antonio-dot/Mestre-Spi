#line 1 "C:/Users/marco/OneDrive/Área de Trabalho/codigos_mikroc/Mestre_spi.c"
sbit NRF_CSN at rb0_bit;
sbit NRF_CE at rb1_bit;
sbit NRF_CSN_direction at trisb0_bit;
sbit NRF_CE_Direction at trisb1_bit;

char estado_anterior=0;

void nrf_write_reg(char reg, char val);

void interrupt()
{
 if(tmr0if_bit)
 {
 tmr0if_bit=0x00;

 }

}

void main()
{
 cmcon=0x07;
 option_reg=0x87;
 intcon=0xa0;
 adcon1=0x06;

 trisa=0x07;
 porta=0x00;

 trisb=0x0f;
 portb=0x00;


 portc=0x00;

 spi1_init();
 NRF_CE_Direction=0x00;
 NRF_CSN_direction=0x00;

 NRF_CE=0x00;
 NRF_CSN=0x01;

 delay_ms(100);


 nrf_write_reg(0x00, 0x0e);
 nrf_write_reg(0x01, 0x00);
 nrf_write_reg(0x05, 0x02);
 nrf_write_reg(0x11, 0x01);

 delay_ms(20);

 while(1)
 {

 if(Button(&portb, 2, 5, 0))
 {
 if(estado_anterior==0)
 {
 NRF_CSN=0;
 spi1_write(0xa0);
 spi1_write(0x01);
 NRF_CSN=0x01;

 NRF_CE=0x01;
 delay_us(15);
 NRF_CE=0x00;

 estado_anterior=0x01;

 }

 }

 else
 {
 if(estado_anterior==1)
 {
 NRF_CSN=0x00;
 spi1_write(0xa0);
 spi1_write(0x00);
 NRF_CSN=0x01;

 NRF_CE=0x01;
 delay_us(15);
 NRF_CE=0x00;

 estado_anterior=0x00;

 }

 }



 }

}

void nrf_write_reg(char reg, char val)
{
 NRF_CSN=0x00;
 spi1_write(0x20 | reg);
 spi1_write(val);
 NRF_CSN=0x01;

}
