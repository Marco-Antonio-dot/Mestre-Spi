sbit NRF_CSN at rb0_bit;
sbit NRF_CE  at rb1_bit;
sbit NRF_CSN_direction at trisb0_bit;
sbit NRF_CE_Direction at trisb1_bit;

char estado_anterior=0;
char control_bt=0;

void nrf_write_reg(char reg, char val);

void interrupt()
{
    if(tmr0if_bit)
    {
        tmr0if_bit=0x00;

    }//end flag de interrupção
    
}//end interrupção

void main() 
{
  cmcon=0x07;
  option_reg=0x87;
  intcon=0xa0;
  adcon1=0x06;
  
  trisa=0x07;
  porta=0x00;
  
  trisb |= 0b00111100;
  portb=0x00;
  
  //trisc=0x10;
  portc=0x00;
  
  spi1_init();
  NRF_CE_Direction=0x00;
  NRF_CSN_direction=0x00;
  NRF_CE=0x00;
  NRF_CSN=0x01;
  
  delay_ms(100);
  
  //inicialização do nrf24l01
  nrf_write_reg(0x00, 0x0e);
  nrf_write_reg(0x01, 0x00);
  nrf_write_reg(0x05, 0x02);
  nrf_write_reg(0x11, 0x01);
  
  while(1)
  {
       control_bt=0x00;
       if(Button(&portb, 2, 5, 0))
          control_bt |=0x01;
       if(Button(&portb, 3, 5, 0))
          control_bt |=0x02;
       if(Button(&portb, 4, 5, 0))
          control_bt |=0x04;
       if(Button(&portb, 5, 5, 0))
          control_bt |=0x08;
    
       if(control_bt !=estado_anterior)
       {
           NRF_CSN=0x00;
           spi1_write(0xa0);
           spi1_write(control_bt);
           NRF_CSN=0x01;
           
           NRF_CE=0x01;
           delay_us(15);
           NRF_CE=0x00;
           
           estado_anterior=control_bt;
       
       }//end if aninhado
       //delay_ms(10);

  }//end while

}//end main

void nrf_write_reg(char reg, char val)
{
   NRF_CSN=0x00;
   spi1_write(0x20 | reg);
   spi1_write(val);
   NRF_CSN=0x01;

}//end