;
;
; Created: 08/01/2025 22:24:31
;

; Definizioni dei registri (parte A)
.DEF mpi = R16 
.DEF Val_value_high = R17     ; Valore letto dall'ADC 
.DEF Val_value_low = R18
.DEF vard1 = R31
.DEF Vth_low = R20 ; Parte bassa della soglia Vth 
.DEF Vth_high = R21 ; Parte alta della soglia Vth 
; Definizione dei registri (Parte BC)
.DEF mpj = R16
.DEF p1 = R18            ; Parte bassa dell'intervallo RR (in ms) 
.DEF p2 = R19            ; Parte alta dell'intervallo RR (in ms) 
.DEF f = R20             ; Frequenza cardiaca (battiti per minuto) 
.DEF current_time = R22  ; Tempo corrente in millisecondi 
.DEF prev_time = R23    ; Tempo del picco precedente 
.DEF RR = R21            ; Intervallo RR 
.DEF display_value = R24 ; valore della f da visualizzare sul display  
.DEF vard2_high = R25
.DEF vard2_low = R26
.DEF soglia_high = R27    ; Soglia per il rilevamento dell'onda R nel segnale ECG
.DEF soglia_low = R28
.DEF ECG_low = R29
.DEF ECG_high = R30
.DEf aiuto = R17
;
; Costanti (Parte A)
.EQU Vth = 860 ; Valore Val corrispondente a 4.2V 
; Costanti (Parte BC)
.EQU ADC_soglia = 100 ; Soglia per il rilevamento dell'onda R (da regolare in base al segnale ECG) 
;
; Tabella dei valori per la visualizzazione (Parte BC)
.CSEG 
.ORG 	0x1FFF
; 
tabella:  
.db 0,0,0,0
.db	1,0,0,1
.db	2,0,0,2
.db	3,0,0,3
.db	4,0,0,4
.db	5,0,0,5
.db	6,0,0,6
.db	7,0,0,7
.db	8,0,0,8
.db	9,0,0,9
.db 10,0,1,0
.db	11,0,1,1
.db	12,0,1,2
.db	13,0,1,3
.db	14,0,1,4
.db	15,0,1,5
.db	16,0,1,6
.db	17,0,1,7
.db	18,0,1,8
.db	19,0,1,9
.db 20,0,2,0
.db	21,0,2,1
.db	22,0,2,2
.db	23,0,2,3
.db	24,0,2,4
.db	25,0,2,5
.db	26,0,2,6
.db	27,0,2,7
.db	28,0,2,8
.db	29,0,2,9
.db 30,0,3,0
.db	31,0,3,1
.db	32,0,3,2
.db	33,0,3,3
.db	34,0,3,4
.db	35,0,3,5
.db	36,0,3,6
.db	37,0,3,7
.db	38,0,3,8
.db	39,0,3,9
.db 40,0,4,0
.db	41,0,4,1
.db	42,0,4,2
.db	43,0,4,3
.db	44,0,4,4
.db	45,0,4,5
.db	46,0,4,6
.db	47,0,4,7
.db	48,0,4,8
.db	49,0,4,9
.db 50,0,5,0
.db	51,0,5,1
.db	52,0,5,2
.db	53,0,5,3
.db	54,0,5,4
.db	55,0,5,5
.db	56,0,5,6
.db	57,0,5,7
.db	58,0,5,8
.db	59,0,5,9
.db 60,0,6,0
.db	61,0,6,1
.db	62,0,6,2
.db	63,0,6,3
.db	64,0,6,4
.db	65,0,6,5
.db	66,0,6,6
.db	67,0,6,7
.db	68,0,6,8
.db	69,0,6,9
.db 70,0,7,0
.db	71,0,7,1
.db	72,0,7,2
.db	73,0,7,3
.db	74,0,7,4
.db	75,0,7,5
.db	76,0,7,6
.db	77,0,7,7
.db	78,0,7,8
.db	79,0,7,9
.db 80,0,8,0
.db	81,0,8,1
.db	82,0,8,2
.db	83,0,8,3
.db	84,0,8,4
.db	85,0,5,5
.db	86,0,8,6
.db	87,0,8,7
.db	88,0,8,8
.db	89,0,8,9
.db 90,0,9,0
.db	91,0,9,1
.db	92,0,9,2
.db	93,0,9,3
.db	94,0,9,4
.db	95,0,9,5
.db	96,0,9,6
.db	97,0,9,7
.db	98,0,9,8
.db	99,0,9,9
;
.db 100,1,0,0
.db	101,1,0,1
.db	102,1,0,2
.db	103,1,0,3
.db	104,1,0,4
.db	105,1,0,5
.db	106,1,0,6
.db	107,1,0,7
.db	108,1,0,8
.db	109,1,0,9
.db 110,1,1,0
.db	111,1,1,1
.db	112,1,1,2
.db	113,1,1,3
.db	114,1,1,4
.db	115,1,1,5
.db	116,1,1,6
.db	117,1,1,7
.db	118,1,1,8
.db	119,1,1,9
.db 120,1,2,0
.db	121,1,2,1
.db	122,1,2,2
.db	123,1,2,3
.db	124,1,2,4
.db	125,1,2,5
.db	126,1,2,6
.db	127,1,2,7
.db	128,1,2,8
.db	129,1,2,9
.db 130,1,3,0
.db	131,1,3,1
.db	132,1,3,2
.db	133,1,3,3
.db	134,1,3,4
.db	135,1,3,5
.db	136,1,3,6
.db	137,1,3,7
.db	138,1,3,8
.db	139,1,3,9
.db 140,1,4,0
.db	141,1,4,1
.db	142,1,4,2
.db	143,1,4,3
.db	144,1,4,4
.db	145,1,4,5
.db	146,1,4,6
.db	147,1,4,7
.db	148,1,4,8
.db	149,1,4,9
.db 150,1,5,0
.db	151,1,5,1
.db	152,1,5,2
.db	153,1,5,3
.db	154,1,5,4
.db	155,1,5,5 
.db	156,1,5,6
.db	157,1,5,7
.db	158,1,5,8
.db	159,1,5,9
.db 160,1,6,0
.db	161,1,6,1
.db	162,1,6,2
.db	163,1,6,3
.db	164,1,6,4
.db	165,1,6,5
.db	166,1,6,6
.db	167,1,6,7
.db	168,1,6,8
.db	169,1,6,9
.db 170,1,7,0
.db	171,1,7,1
.db	172,1,7,2
.db	173,1,7,3
.db	174,1,7,4
.db	175,1,7,5
.db	176,1,7,6
.db	177,1,7,7
.db	178,1,7,8
.db	179,1,7,9
.db 180,1,8,0
.db	181,1,8,1
.db	182,1,8,2
.db	183,1,8,3
.db	184,1,8,4
.db	185,1,5,5
.db	186,1,8,6
.db	187,1,8,7
.db	188,1,8,8
.db	189,1,8,9
.db 190,1,9,0
.db	191,1,9,1
.db	192,1,9,2
.db	193,1,9,3
.db	194,1,9,4
.db	195,1,9,5
.db	196,1,9,6
.db	197,1,9,7
.db	198,1,9,8
.db	199,1,9,9
;
.db 200,2,0,0
.db	201,2,0,1
.db	202,2,0,2
.db	203,2,0,3
.db	204,2,0,4
.db	205,2,0,5
.db	206,2,0,6
.db	207,2,0,7
.db	208,2,0,8
.db	209,2,0,9
.db 210,2,1,0
.db	211,2,1,1
.db	212,2,1,2
.db	213,2,1,3
.db	214,2,1,4
.db	215,2,1,5
.db	216,2,1,6
.db	217,2,1,7
.db	218,2,1,8
.db	219,2,1,9
.db 220,2,2,0
.db	221,2,2,1
.db	222,2,2,2
.db	223,2,2,3
.db	224,2,2,4
.db	225,2,2,5
.db	226,2,2,6
.db	227,2,2,7
.db	228,2,2,8
.db	229,2,2,9
.db 230,1,3,0
.db	231,2,3,1
.db	232,2,3,2
.db	233,2,3,3
.db	234,2,3,4
.db	235,2,3,5
.db	236,2,3,6
.db	237,2,3,7
.db	238,2,3,8
.db	239,2,3,9
.db 240,2,4,0
.db	241,2,4,1
.db	242,2,4,2
.db	243,2,4,3
.db	244,2,4,4
.db	245,2,4,5
.db	246,2,4,6
.db	247,2,4,7
.db	248,2,4,8
.db	249,2,4,9
.db 250,2,5,0
.db	251,2,5,1
.db	252,2,5,2
.db	253,2,5,3
.db	254,2,5,4
.db	255,2,5,5
;
.CSEG
.ORG 0x0000					 
;
; Variabile di stato per fermare il loop
stop_loop:
    .db 0
;
; INTERRUPT VECTORS FOLLOW
 	jmp RESET 				; vector 1:		Reset Handler
	jmp EXT_INT0            ; vector 2: External Interrupt Request 0
	jmp TIM2_COMPA			; vector 8:		Timer2 Compare A handler
	jmp TIM2_OVF			; vector 10:	Timer2 Overflow Handler
	jmp TIM0_OVF 			; vector 17:	Timer0 Overflow Handler
; END OF INTERRUPT VECTORS
;
RESET:
;
; Inizializzazione dello stack (Parte A)
	ldi     mpi,HIGH(RAMEND)
    out     SPH,mpi
   	ldi     mpi,LOW(RAMEND)
   	out     SPL,mpi
;
; Inizializzazione dello stack (parte BC)
	ldi     mpj,HIGH(RAMEND)
    out     SPH,mpj
   	ldi     mpj,LOW(RAMEND)
   	out     SPL,mpj   
; Inizializzazione del pin LED (PB5 in uscita) (Parte A)
    in	    mpi, DDRB
	ldi	    mpi, 0b0010_0000
	out	    DDRB, mpi
; Spegnimento iniziale del LED (Parte A)
    in      mpi, PORTB         
    ldi     mpi, 0b1101_1111     ; Resetta il quinto bit (PB5)
    out     PORTB, mpi  
; Inizializzazione in uscita dei primi 7 bit della porta D. PD0 - PD3 = ABCD; PD4 = LE centinaia; PD5 = LE decine; PD6 = LE unit�. (Parte BC)
	ldi		mpj,0b0111_1111
	out		DDRD,mpj
	ldi		mpj, 0b0111_0000			; mette a 1 i LE dei 4511 (condizione di memoria)
	out		PORTD, mpj	
; Inizializzazione del pin del pulsante per fermare il loop (PD2 come ingresso)
    ldi     mpi, 0b1111_1011     ; Configura PD2 come ingresso
    out     DDRD, mpi            ; Scrivi nel registro DDRD
; Abilita il pull-up interno per PD2
    in      mpi, PORTD
    ori     mpi, 0b0000_0100     ; Imposta PD2 alto per abilitare il pull-up interno
    out     PORTD, mpi
; Configurazione dell'interrupt esterno INT0 per il pulsante
    ldi     mpi, 0b0001_0000     ; Abilita l'interrupt su INT0 (PD2)
    out     EIMSK, mpi           ; Abilita l'interrupt esterno
    ldi     mpi, 0b0000_0001     ; Imposta l'interrupt su un fronte di discesa 
    out     EICRA, mpi           ; Configura il tipo di interrupt per INT0
; Divide per otto la frequenza del clock interno (16 MHz) (Parte A e BC)
    ldi     mpi, 0b1000_0000
    sts     CLKPR, mpi           ; Abilita la programmazione del prescaler
    ldi     mpi, 0b0000_0011
    sts     CLKPR, mpi           ; Programma la divisione per 8 del clock interno
; Configurazione Timer0 (Parte A)
    ldi     mpi, 0b0000_0101    ; Seleziona prescaler passo 1024 (se 2 MHz allora 512 us)
    out     TCCR0B, mpi
    ldi     mpi, 244            ; Il valore massimo che TCNT0 pu� raggiungere (intervalli da 5,6 ms)
    out     TCNT0, mpi          ; Inizializza in contatore del Timer0
    ldi     mpi, 0b0000_0001
    sts     TIMSK0, mpi         ; Abilita l'interrupt di overflow per Timer0
;
    ldi     vard1, 178 ; numero di overflow necessari per ottenere circa 1000ms (996,8 ms)
; Configurazione Timer2 per un intervallo di 2 ms (Parte BC)
    ldi     mpj, 0b0000_0111    ; Seleziona il prescaler 1024 per Timer2 
	sts     TCCR2B, mpj         ; ****** � stato usato "sts" anzich� "out" perch� Indirizzo di TCCR2B � > 0x3F
	ldi     mpj, 251            ; Imposta il valore di TCNT2 per ottenere un interrupt ogni 2 ms 
	sts     TCNT2, mpj          ; Inizializza il contatore del Timer 2
    ldi     mpj, 0b0000_0001
    sts     TIMSK2, mpj         ; Abilita l'interrupt di overflow di Timer 2
;
; Inizializza variabili di tempo (Parte BC)
    ldi current_time, 0 
    ldi prev_time, 0 
    ldi vard2_high, 0x03    ; Imposta la parte alta di vard2 (1000 � 256 = 3)
    ldi vard2_low, 0xE8     ; Imposta la parte bassa di vard2 (1000 % 256 = 232); Numero di interrupt per 2 secondi (2 ms * 1000 = 2000 ms = 2 secondi) 
;
    sei 
; Caricamento delle soglie (Parte A)
    ldi Vth_high, high(Vth) ; Carica la parte alta di Vl 
    ldi Vth_low, low(Vth) ; Carica la parte bassa di Vl 
;
; Variabili per il calcolo dell'intervallo R-R  (Parte BC)
    ldi RR, 0 
    ldi f, 0 ;(in battiti per minuto)
	ldi p1, 0
	ldi p2, 0
	ldi aiuto, 0
;
; Caricamento delle soglie  (Parte BC)
    ldi soglia_high, high(ADC_soglia) ; Carica la parte alta soglia 
    ldi soglia_low, low(ADC_soglia) ; Carica la parte bassa soglia 
;
MAIN_LOOP:
    ; Controllo variabile di stato � impostata per fermare il loop
    lds mpi, stop_loop
    cpi mpi, 1
    breq END_LOOP
	;
    cpi vard1, 0
    brne CONTROLLO_BC
    ldi vard1, 178         ; Se vard1 = 0, sono passati 1000 ms, quindi chiamo Subroutine_A
	; Caricamento delle soglie (Parte A)
    ldi Vth_high, high(Vth) ; Carica la parte alta di Vl 
    ldi Vth_low, low(Vth) ; Carica la parte bassa di Vl 
    rcall Subroutine_A
    rjmp MAIN_LOOP
;
END_LOOP:
    ; Loop infinito per fermare l'esecuzione
    rjmp END_LOOP
;
CONTROLLO_BC:
    ldi aiuto, 0
    cp vard2_high, aiuto    ; Controlla se vard2_high � 0
    brne MAIN_LOOP          ; Se vard2_high non � zero, torna a MAIN_LOOP
    cp vard2_low, aiuto     ; Controlla se vard2_low � 0
    brne MAIN_LOOP          ; Se vard2_low non � zero, torna a MAIN_LOOP
	ldi vard2_high, 0x03   ; Imposta la parte alta di vard2 (1000 � 256 = 3)
    ldi vard2_low, 0xE8    ; Imposta la parte bassa di vard2 (1000 % 256 = 232)
    rcall Subroutine_BC    ; Esegui Subroutine_BC
    rjmp MAIN_LOOP         ; Torna al MAIN_LOOP
    
;********************** PARTE A **********************
;Programma di monitoraggio della tensione
; Accende e spegne il LED sulla base di una soglia di tensione Vth
Subroutine_A:
    rcall   READ_ADC_i                 ; Routine per leggere l'ADC
    cp      Val_value_high, Vth_high 
	brsh    CHECK_VTH_LOW              ; Se Val_value_high >= Vth_high, accendi il LED         
    rjmp    TURN_ON_LED               ; Altrimenti, spegni il LED
;
CHECK_VTH_LOW: 
    brne     TURN_OFF_LED                ; Se Val_value_high > Vth_high, accendi il LED
    cp       Val_value_low, Vth_low     ; Confronta la parte bassa di Val_value con Vth_low 
	brsh     TURN_ON_LED                ; Se Val_value_low < Vth_low, accendi il LED
	rjmp     TURN_OFF_LED               ; Altrimenti, spegni il LED
;
TURN_ON_LED:
    in	    mpi, PORTB
	ldi 	mpi, 0b0010_0000
	out   	PORTB, mpi         
    ret      
;
TURN_OFF_LED:
    in	    mpi, PORTB
	ldi 	mpi, 0b1101_1111
	out   	PORTB, mpi         
    ret

; Per configurare e avviare l'ADC per leggere un valore analogico da un pin specifico, e poi salvare il risultato in Val_value.
READ_ADC_i:
    ; Configurazione dell'ADC (singola conversione, canale 1)
	; 1. Disabilita la funzione digitale per il pin ADC1
    ldi     mpi, 0x02                  ; Disabilita il pin ADC1 (A1) come ingresso digitale
    out     DIDR0, mpi                 ; Scrive nel registro DIDR0 per disabilitare la funzione digitale
	;
    ldi     mpi, 0x01           ; Riferimento di tensione AVcc (5V su Arduino1), canale ADC1
    out     ADMUX, mpi          ; ADMUX -> registro di selezione del canale
    ldi     mpi, 0xC0           ; Abilita ADC, avvia conversione, prescaler 64 (divide la frequenza di clock per 64)
    out     ADCSRA, mpi
;
WAIT_ADC_i:
    in      mpi, ADCSRA
    sbrs    mpi, ADIF           ; Attendi il completamento della conversione
    rjmp    WAIT_ADC_i
;
    ; Conversione completata, leggi risultato
    in      mpi, ADCL           ; Leggi byte basso
    mov     Val_value_low, mpi      ; Salva byte basso
    in      mpi, ADCH           ; Leggi byte alto
    mov     Val_value_high, mpi      ;(per lettura 10 bit)
    ret
;
;********************** PARTE B **********************
; Conversione ADC con visualizzazione su display 7 segmenti
; Legge un valore ADC, calcola il valore decimale e visualizza sui display a 7 segmenti.
Subroutine_BC:
    rcall   READ_ADC_j
    cp      ECG_high, soglia_high    
	brsh    CHECK_P1                 ; Se ECG_high >= soglia_high, vai a CHECK_P1
    cp      ECG_low, soglia_low      
    brsh    CHECK_P1                 ; Se ECG_low >= soglia_low, vai a CHECK_P1
    ; Se entrambi i confronti falliscono (ECG < soglia), continua la lettura
    rjmp    CONTINUA_LETTURA         
;
CONTINUA_LETTURA:
    rjmp     Subroutine_BC
;
CHECK_P1:
    ldi     aiuto , 0
    cp      p1, aiuto
    breq    RILEVA_P1           ; Se p1 == 0, salva il valore in p1
	rjmp    RILEVA_P2
;
RILEVA_P1:
    ; Salva il valore in p1
    mov      p1, current_time
	; Salva anche il tempo corrente in prev_time
    mov      prev_time, current_time
    rjmp     CONTINUA_LETTURA
;
RILEVA_P2:
    mov      p2, current_time  
	rjmp     CALCOLO_RR
;
CALCOLO_RR:
; Calcola l'intervallo R-R in millisecondi
    sub      RR, p2                 ; Calcola la differenza tra p2 e p1 per l'intervallo R-R
    sub      RR, p1
	mov      p1, p2
	ldi      p2, 0
	rjmp     CALCOLO_F
;
CALCOLO_F:
; Frequenza�(bpm)= (RR/256)/(60000/256) per semplificare la divisione a 8bit invece che a 16
    ldi aiuto, 234       ; Carica il valore pre-scalato (60000/256)
    mov R3, RR        ; Copia il valore di RR (in ms) nel registro R3
    rcall divisione_8bit ; Chiama la subroutine di divisione a 8 bit
    mov f, R6         ; Salva il risultato finale in f
    rjmp VISUAL_F

; Subroutine per divisione a 8 bit
divisione_8bit:
    clr R6            ; Inizializza il registro del risultato
loop_div8:
    cp R2, R3         ; Confronta il dividendo con il divisore
    brlo fine_div8    ; Se il dividendo � minore, termina
    sub R2, R3        ; Sottrae il divisore dal dividendo
    inc R6            ; Incrementa il risultato
    rjmp loop_div8    ; Ripete il ciclo
fine_div8:
    ret               ; Ritorna dalla subroutine
;
;********************** PARTE C **********************
; visualizzare la frequenza cardiaca su display a sette segmenti 
; segnalare tachicardia ventricolare (VT) e tachicardia ventricolare veloce (FVT) 
VISUAL_F:
    ; Convertire il valore di frequenza cardiaca in un formato adatto per i display
	;
    ; Estrarre le centinaia, decine e unit�
    mov     mpj, f             
    ldi     ZH, high(tabella) ; Inizializza ZH con la parte alta dell'indirizzo della tabella
    ldi     ZL, low(tabella)  ; Inizializza ZL con la parte bassa dell'indirizzo della tabella
	;
    ; Calcola l'indice della tabella
	ldi     aiuto, 4
    mul     mpj, aiuto          ; Moltiplica f per 4 (per ottenere l'indice corretto)
    add     ZL, R0          ; Punta alla cella della tabella che corrisponde al valore letto dall'ADC
    adc     ZH, R1

    ; Leggi i valori dalla tabella
    lpm     mpj, Z+          ; Legge il primo valore (uscita ADC)
    ; Non usiamo il primo valore per il display, quindi lo ignoriamo

    lpm     mpj, Z+           ; Legge il secondo valore (centinaia)
    ori     mpj, 0b0111_0000  ; Imposta i bit per il display
    out     PORTD, mpj        ; Scrive in uscita la cifra delle centinaia
    andi    mpj, 0b0110_1111  ; Prepara PD4 a livello basso (LE centinaia)
    out     PORTD, mpj       ; Abilita LE centinaia
    nop                      ; Istruzioni di attesa
    nop
    nop
    nop
    nop
    ori     mpj, 0b0111_0000  ; Alza LE centinaia
    out     PORTD, mpj

    lpm     mpj, Z+           ; Legge il terzo valore (decine)
    ori     mpj, 0b0111_0000  ; Imposta i bit per il display
    out     PORTD, mpj        ; Scrive in uscita la cifra delle decine
    andi    mpj, 0b0101_1111  ; Prepara PD5 a livello basso (LE decine)
    out     PORTD, mpj        ; Abilita LE decine
    nop                      ; Istruzioni di attesa
    nop
    nop
    nop
    nop
    ori     mpj, 0b0111_0000  ; Alza LE decine
    out     PORTD, mpj

    lpm     mpj, Z+           ; Legge il quarto valore (unit�)
    ori     mpj, 0b0111_0000  ; Imposta i bit per il display
    out     PORTD, mpj        ; Scrive in uscita la cifra delle unit�
    andi    mpj, 0b0011_1111  ; Prepara PD6 a livello basso (LE unit�)
    out     PORTD, mpj        ; Abilita LE unit�
    nop                      ; Istruzioni di attesa
    nop
    nop
    nop
    nop
    ori     mpj, 0b0111_0000  ; Alza LE unit�
    out     PORTD, mpj

    ret
;
Subroutine_BC_2:
	cpi     f, 170           ; Confronta f con 170
    brlt    NORMAL           ; Se f < 170
	cpi     f, 200           ; Confronta f con 200
    brlt    VT               ; Se 170 <= f < 200
	cpi     f, 255           ; Confronta f con 255
    brlt    FVT              ; Se 200 < f < 255
	ret
;
NORMAL:
; Spegni il LED (PB0)
    ldi     mpj, 0b11111110    
    out     PORTB, mpj        
    ret             
;
VT:
    ; Accendi il LED blu
    ldi     mpj, 0b11111011    ; Imposta PB0 a LOW (LED rosso spento), PB1 a HIGH (verde spento), PB2 a LOW (LED blu acceso)
    out     PORTB, mpj        ; Accendi il LED blu
    rcall   DELAY_SLOW        ; Ritardo per il lampeggiamento lento
    ; Spegni il LED
    ldi     mpj, 0b11111111    ; Imposta tutti i pin a HIGH (LED spento)
    out     PORTB, mpj        ; Spegni il LED
    rcall   DELAY_SLOW        ; Ritardo per il lampeggiamento lento
    ret
;
FVT:
    ; Accendi il LED rosso
    ldi     mpj, 0b11111010    ; Imposta PB0 a LOW (LED rosso acceso), PB1 a HIGH (verde spento), PB2 a HIGH (blu spento)
    out     PORTB, mpj         ; Accendi il LED rosso
    rcall   DELAY_FAST         ; Ritardo per il lampeggiamento veloce
    ; Spegni il LED
    ldi     mpj, 0b11111111    ; Imposta tutti i pin a HIGH (LED spento)
    out     PORTB, mpj        ; Spegni il LED
    rcall   DELAY_FAST         ; Ritardo per il lampeggiamento veloce
    ret
;
DELAY_SLOW:
    ldi     mpj, 100           ; Imposta un valore per il ritardo
DELAY_LOOP_SLOW:
    nop                       ; Operazione no-op (puoi aggiungere pi� nop per aumentare il ritardo)
    dec     mpj                ; Decrementa il contatore
    brne    DELAY_LOOP_SLOW        ; Ripeti finch� mp non � zero
    ret                       ; Ritorna dalla routine di ritardo
;
DELAY_FAST:
    ldi     mpj, 20            ; Imposta un valore per il ritardo (puoi regolare questo valore)
DELAY_LOOP_FAST:
    nop                       ; Operazione no-op (puoi aggiungere pi� nop per aumentare il ritardo)
    dec     mpj                ; Decrementa il contatore
    brne    DELAY_LOOP_FAST   ; Ripeti finch� mp non � zero
    reti                      ; Ritorna dalla routine di ritardo

; Per configurare e avviare l'ADC per leggere un valore analogico da un pin specifico

READ_ADC_j:
    ; Configurazione dell'ADC (singola conversione, canale 0)
	; 1. Disabilita la funzione digitale per il pin ADC0
    ldi     mpj, 0x01                  ; Disabilita il pin ADC0 (A0) come ingresso digitale
    out     DIDR0, mpj                 ; Scrive nel registro DIDR0 per disabilitare la funzione digitale
	;
    ; Configurazione dell'ADC (singola conversione, canale 0)
    ldi     mpj, 0x40           ; Riferimento di tensione AVcc (5V su Arduino1), canale ADC0
    out     ADMUX, mpj          ; ADMUX -> registro di selezione del canale
    ldi     mpj, 0xC0           ; Abilita ADC, avvia conversione, prescaler 64 (divide la frequenza di clock per 64)
    out     ADCSRA, mpj
;
WAIT_ADC_j:
    in      mpj, ADCSRA
    sbrs    mpj, ADIF           ; Attendi il completamento della conversione
    rjmp    WAIT_ADC_j
;
    ; Conversione completata, leggi risultato
    in      mpj, ADCL           ; Leggi byte basso
    mov     ECG_low, mpj            ; Salva byte basso
    in      mpj, ADCH           ; Leggi byte alto
    mov     ECG_high, mpj          ;(per lettura a 10 bit)
    ret
; 
LABELS_P1:
    rjmp RILEVA_P1
;
LABELS_P2:
    rjmp RILEVA_P2
;
EXT_INT0:
    ; Salva i registri temporanei
    push mpi
    in mpi, SREG
    push mpi

    ; Imposta la variabile di stato per fermare il loop
    ldi mpi, 1
    sts stop_loop, mpi

    ; Ripristina i registri temporanei
    pop mpi
    out SREG, mpi
    pop mpi
    reti
;
TIM0_OVF:
;
; salva valore di mp e SREG
    push mpi
    in mpi,SREG
    push mpi
;
    ldi  mpi,244
    out TCNT0,mpi             ; resetta il contatore TCNT0
    dec vard1                 ; decrementa la variabile 'vard'
;
    ; Se 'vard' arriva a 0, leggi l'ADC e aggiorna Val_value
    cpi vard1, 0
    brne  CONTINUARE         ; Se 'vard' non � 0, continua
    rcall READ_ADC_i           ; Leggi l'ADC e salva in Val_value
    ldi vard1, 178              ; Reset del contatore 'vard' per il prossimo ciclo
;
CONTINUARE:
; ripristina valore SREG ed mp
    pop mpi
    out SREG,mpi
    pop mpi
;       
    reti                    ; ritorna dall'interrupt
;
TIM2_OVF: 
    push mpj
    in mpj, SREG
    push mpj
	;
    inc current_time
	;
	ldi mpj, 251
	sts TCNT2, mpj
    ; Decrementa la parte bassa di vard2 (vard2_low)
    dec     vard2_low        
    brne    CONTINUE         ; Se vard2_low non � 0, continua
    
    ; Quando vard2_low � 0, decrementa la parte alta di vard2 (vard2_high)
    ldi     vard2_low, 0xFF  ; Reset della parte bassa (0xFF) a 255
    dec     vard2_high       ; Decrementa la parte alta di vard2
    
    ; Se vard2_high � 0 e vard2_low � 0, significa che abbiamo raggiunto 1000 (2 secondi)
    cp      vard2_high, R0
    cp      vard2_low, R0
    brne    CONTINUE         ; Se uno dei due registri non � zero, continua
    
    ; Se vard2 � 0 (dopo 1000 intervalli di 2 ms), aggiorna la f e visualizza
    rcall   READ_ADC_j       ; Esegui la lettura dell'ADC
	cp      ECG_high, soglia_high        ; Confronta i byte alti di ECG e soglia
    brlo    CONTINUE                     ; Se ECG_high < soglia_high, salta a CONTINUE
    ; Se i byte alti sono uguali, confronta i byte bassi
    cp      ECG_low, soglia_low          ; Confronta i byte bassi di ECG e soglia
    brlo    CONTINUE                     ; Se ECG_low < soglia_low, salta a CONTINUE
    ; Se arriviamo qui, significa che ECG >= soglia, esegui il codice successivo
    cp      p1, R0            ; Confronta p1 con 0
    breq    LABELS_P1          ; Se p1 � 0, esegui l'azione P1
    rjmp    LABELS_P2        ; Altrimenti, esegui l'azione P2
	rjmp    CONTINUE
    ;
CONTINUE:
pop mpj
out SREG, mpj
pop mpj
;                      
    reti                    ; vector 10:   Timer2 Overflow Handler
;

TIM2_COMPA:     
    inc current_time        ; Incrementa il tempo corrente              
    reti                    ; vector 15:   Timer 0 CompareA handler
;
