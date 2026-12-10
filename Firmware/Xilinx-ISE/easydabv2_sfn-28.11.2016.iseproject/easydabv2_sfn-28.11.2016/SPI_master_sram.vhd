-- reference http://www.lothar-miller.de/s9y/categories/45-SPI-Master

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity SPI_Master_sram is  -- SPI-Modus 0: CPOL=0, CPHA=0
    Port ( TX_Data  : in  STD_LOGIC_VECTOR (7 downto 0); -- Sendedaten
           RX_Data  : out STD_LOGIC_VECTOR (7 downto 0); -- Empfangsdaten
           MOSI     : out STD_LOGIC;                           
           MISO     : in  STD_LOGIC;
           SCLK     : out STD_LOGIC;
           TX_Start : in  STD_LOGIC;
           TX_Done  : out STD_LOGIC;
           clk      : in  STD_LOGIC;
			  rst_n    : in  STD_LOGIC
         );
end SPI_Master_sram;

architecture Behavioral of SPI_Master_sram is
  
--  type   spitx_states is (spi_stx,spi_txactive,spi_etx);
  type   spitx_states is (spi_stx,spi_txactive);
  signal spitxstate    : spitx_states := spi_stx;

  signal spiclk    : std_logic;
  signal spiclklast: std_logic;

  signal bitcounter    : integer range 0 to 8; -- wenn bitcounter = Laenge --> alle Bits uebertragen
  signal tx_reg        : std_logic_vector(7 downto 0) := (others=>'0');
  signal rx_reg        : std_logic_vector(7 downto 0) := (others=>'0');

begin
  ------ Verwaltung --------
  process begin 
	if(rst_n = '0') then
		-- Reset conditions
      TX_Done     <= '1';
      bitcounter  <= 8;
      spiclk      <= '0'; -- SPI-Modus 0	
		spitxstate  <= spi_stx;
		spiclklast  <= '1';
	elsif(clk'event and clk = '1') then
		-- Next data state
     spiclklast <= spiclk;
     case spitxstate is
       when spi_stx =>
             TX_Done     <= '1';
             bitcounter  <= 8;
             spiclk      <= '0'; -- SPI-Modus 0
             if(TX_Start = '1') then 
                spitxstate <= spi_txactive;
					 TX_Done     <= '0';
             end if;

       when spi_txactive =>  -- Daten aus tx_reg uebertragen
                spiclk <= not spiclk;
                if (bitcounter=0) then -- alle Bits uebertragen -> deselektieren
                   spiclk     <= '0';  -- SPI-Modus 0 ????????????????
						 spitxstate <= spi_stx;
					 elsif(spiclk='1') then    -- SPI-Modus 0
                   bitcounter <= bitcounter-1;  
                end if;  
     end case;		
	end if;
  end process;   
  
  ---- Empfangsschieberegister -----
  process begin 
     wait until rising_edge(CLK);
     if (spiclk='1' and  spiclklast='0') then -- SPI-Modus 0
        rx_reg <= rx_reg(rx_reg'left-1 downto 0) & MISO;
     end if;
  end process;   
     
  ---- Sendeschieberegister -------
  process begin 
     wait until rising_edge(CLK);
     if (spitxstate=spi_stx) then   -- Zurücksetzen, wenn SS inaktiv
        tx_reg <= TX_Data;
     end if;
	  if (spiclk='1' and  spiclklast='0') then -- SPI-Modus 0
        tx_reg <= tx_reg(tx_reg'left-1 downto 0) & tx_reg(0);
     end if;
  end process;   

  SCLK    <= spiclk;
  MOSI    <= tx_reg(tx_reg'left);
  RX_Data <= rx_reg;
  
end Behavioral;
