
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;Mestre_spi.c,10 :: 		void interrupt()
;Mestre_spi.c,12 :: 		if(tmr0if_bit)
	BTFSS      TMR0IF_bit+0, BitPos(TMR0IF_bit+0)
	GOTO       L_interrupt0
;Mestre_spi.c,14 :: 		tmr0if_bit=0x00;
	BCF        TMR0IF_bit+0, BitPos(TMR0IF_bit+0)
;Mestre_spi.c,16 :: 		}//end flag de interrupção
L_interrupt0:
;Mestre_spi.c,18 :: 		}//end interrupção
L_end_interrupt:
L__interrupt12:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;Mestre_spi.c,20 :: 		void main()
;Mestre_spi.c,22 :: 		cmcon=0x07;
	MOVLW      7
	MOVWF      CMCON+0
;Mestre_spi.c,23 :: 		option_reg=0x87;
	MOVLW      135
	MOVWF      OPTION_REG+0
;Mestre_spi.c,24 :: 		intcon=0xa0;
	MOVLW      160
	MOVWF      INTCON+0
;Mestre_spi.c,25 :: 		adcon1=0x06;
	MOVLW      6
	MOVWF      ADCON1+0
;Mestre_spi.c,27 :: 		trisa=0x07;
	MOVLW      7
	MOVWF      TRISA+0
;Mestre_spi.c,28 :: 		porta=0x00;
	CLRF       PORTA+0
;Mestre_spi.c,30 :: 		trisb=0x0f;
	MOVLW      15
	MOVWF      TRISB+0
;Mestre_spi.c,31 :: 		portb=0x00;
	CLRF       PORTB+0
;Mestre_spi.c,34 :: 		portc=0x00;
	CLRF       PORTC+0
;Mestre_spi.c,36 :: 		spi1_init();
	CALL       _SPI1_Init+0
;Mestre_spi.c,37 :: 		NRF_CE_Direction=0x00;
	BCF        TRISB1_bit+0, BitPos(TRISB1_bit+0)
;Mestre_spi.c,38 :: 		NRF_CSN_direction=0x00;
	BCF        TRISB0_bit+0, BitPos(TRISB0_bit+0)
;Mestre_spi.c,40 :: 		NRF_CE=0x00;
	BCF        RB1_bit+0, BitPos(RB1_bit+0)
;Mestre_spi.c,41 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Mestre_spi.c,43 :: 		delay_ms(100);
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main1:
	DECFSZ     R13+0, 1
	GOTO       L_main1
	DECFSZ     R12+0, 1
	GOTO       L_main1
	NOP
	NOP
;Mestre_spi.c,46 :: 		nrf_write_reg(0x00, 0x0e);
	CLRF       FARG_nrf_write_reg_reg+0
	MOVLW      14
	MOVWF      FARG_nrf_write_reg_val+0
	CALL       _nrf_write_reg+0
;Mestre_spi.c,47 :: 		nrf_write_reg(0x01, 0x00);
	MOVLW      1
	MOVWF      FARG_nrf_write_reg_reg+0
	CLRF       FARG_nrf_write_reg_val+0
	CALL       _nrf_write_reg+0
;Mestre_spi.c,48 :: 		nrf_write_reg(0x05, 0x02);
	MOVLW      5
	MOVWF      FARG_nrf_write_reg_reg+0
	MOVLW      2
	MOVWF      FARG_nrf_write_reg_val+0
	CALL       _nrf_write_reg+0
;Mestre_spi.c,49 :: 		nrf_write_reg(0x11, 0x01);
	MOVLW      17
	MOVWF      FARG_nrf_write_reg_reg+0
	MOVLW      1
	MOVWF      FARG_nrf_write_reg_val+0
	CALL       _nrf_write_reg+0
;Mestre_spi.c,51 :: 		delay_ms(20);
	MOVLW      26
	MOVWF      R12+0
	MOVLW      248
	MOVWF      R13+0
L_main2:
	DECFSZ     R13+0, 1
	GOTO       L_main2
	DECFSZ     R12+0, 1
	GOTO       L_main2
	NOP
;Mestre_spi.c,53 :: 		while(1)
L_main3:
;Mestre_spi.c,56 :: 		if(Button(&portb, 2, 5, 0))
	MOVLW      PORTB+0
	MOVWF      FARG_Button_port+0
	MOVLW      2
	MOVWF      FARG_Button_pin+0
	MOVLW      5
	MOVWF      FARG_Button_time_ms+0
	CLRF       FARG_Button_active_state+0
	CALL       _Button+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main5
;Mestre_spi.c,58 :: 		if(estado_anterior==0)
	MOVF       _estado_anterior+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main6
;Mestre_spi.c,60 :: 		NRF_CSN=0;
	BCF        RB0_bit+0, BitPos(RB0_bit+0)
;Mestre_spi.c,61 :: 		spi1_write(0xa0);
	MOVLW      160
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Mestre_spi.c,62 :: 		spi1_write(0x01);
	MOVLW      1
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Mestre_spi.c,63 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Mestre_spi.c,65 :: 		NRF_CE=0x01;
	BSF        RB1_bit+0, BitPos(RB1_bit+0)
;Mestre_spi.c,66 :: 		delay_us(15);
	MOVLW      4
	MOVWF      R13+0
L_main7:
	DECFSZ     R13+0, 1
	GOTO       L_main7
	NOP
	NOP
;Mestre_spi.c,67 :: 		NRF_CE=0x00;
	BCF        RB1_bit+0, BitPos(RB1_bit+0)
;Mestre_spi.c,69 :: 		estado_anterior=0x01;
	MOVLW      1
	MOVWF      _estado_anterior+0
;Mestre_spi.c,71 :: 		}//end if aninhado
L_main6:
;Mestre_spi.c,73 :: 		}//end if principal
	GOTO       L_main8
L_main5:
;Mestre_spi.c,77 :: 		if(estado_anterior==1)
	MOVF       _estado_anterior+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main9
;Mestre_spi.c,79 :: 		NRF_CSN=0x00;
	BCF        RB0_bit+0, BitPos(RB0_bit+0)
;Mestre_spi.c,80 :: 		spi1_write(0xa0);
	MOVLW      160
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Mestre_spi.c,81 :: 		spi1_write(0x00);
	CLRF       FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Mestre_spi.c,82 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Mestre_spi.c,84 :: 		NRF_CE=0x01;
	BSF        RB1_bit+0, BitPos(RB1_bit+0)
;Mestre_spi.c,85 :: 		delay_us(15);
	MOVLW      4
	MOVWF      R13+0
L_main10:
	DECFSZ     R13+0, 1
	GOTO       L_main10
	NOP
	NOP
;Mestre_spi.c,86 :: 		NRF_CE=0x00;
	BCF        RB1_bit+0, BitPos(RB1_bit+0)
;Mestre_spi.c,88 :: 		estado_anterior=0x00;
	CLRF       _estado_anterior+0
;Mestre_spi.c,90 :: 		}//end if aninhado
L_main9:
;Mestre_spi.c,92 :: 		}//end else
L_main8:
;Mestre_spi.c,96 :: 		}//end
	GOTO       L_main3
;Mestre_spi.c,98 :: 		}//end main
L_end_main:
	GOTO       $+0
; end of _main

_nrf_write_reg:

;Mestre_spi.c,100 :: 		void nrf_write_reg(char reg, char val)
;Mestre_spi.c,102 :: 		NRF_CSN=0x00;
	BCF        RB0_bit+0, BitPos(RB0_bit+0)
;Mestre_spi.c,103 :: 		spi1_write(0x20 | reg);
	MOVLW      32
	IORWF      FARG_nrf_write_reg_reg+0, 0
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Mestre_spi.c,104 :: 		spi1_write(val);
	MOVF       FARG_nrf_write_reg_val+0, 0
	MOVWF      FARG_SPI1_Write_data_+0
	CALL       _SPI1_Write+0
;Mestre_spi.c,105 :: 		NRF_CSN=0x01;
	BSF        RB0_bit+0, BitPos(RB0_bit+0)
;Mestre_spi.c,107 :: 		}//end
L_end_nrf_write_reg:
	RETURN
; end of _nrf_write_reg
