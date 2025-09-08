Please include your answers to the questions below with your submission, entering into the space below each question
See [Mastering Markdown](https://guides.github.com/features/mastering-markdown/) for github markdown formatting if desired.

*Be sure to take measurements with logging disabled to ensure your logging logic is not impacting current/time measurements.*

*Please include screenshots of the profiler window detailing each current measurement captured.  See the file Instructions to add screenshots in assignment.docx in the ECEN 5823 Student Public Folder.* 

1. What is the average current per period? (Remember, once you have measured your average current, average current is average current over all time. Average current doesn’t carry with it the units of the timespan over which it was measured).
   Answer: 16.53uA
   <br>Screenshot:  
   ![Avg_current_per_period](Screenshots/Q1_NEW.png)  

2. What is the ave current from the time we sleep the MCU to EM3 until we power-on the 7021 in response to the LETIMER0 UF IRQ?
   Answer: 2.11 uA
   <br>Screenshot:  
   ![Avg_current_LPM_Off](Screenshots/Q2_new.png)  

3. What is the ave current from the time we power-on the 7021 until we get the COMP1 IRQ indicating that the 7021's maximum time for conversion (measurement) has expired.
   Answer: 119.99 uA
   <br>Screenshot:  
   ![Avg_current_LPM_Off](Screenshots/q3_new.png)  

4. How long is the Si7021 Powered On for 1 temperature reading?
   Answer: 19.50 ms
   <br>Screenshot:  
   ![duration_lpm_on](Screenshots/q4_new.png)  

5. Given the average current per period from Q1, calculate the operating time of the system for a 1000mAh battery? - ignoring battery manufacturers, efficiencies and battery derating - just a first-order calculation.
   Answer (in hours):  60,496 hours
   
6. How has the power consumption performance of your design changed since the previous assignment?
   Answer: In Assignment 3, power consumption was higher due to blocking I2C and polling-based delays, which kept the MCU awake in EM0 for longer than necessary. In Assignment 4, these were replaced with interrupt-driven I2C and timers, allowing the MCU to sleep (EM1/EM3) while waiting for tasks instead of staying active. The event-driven state machine optimizes wake-ups, reducing unnecessary time in EM0, while better power management and optimized sensor handling ensure peripherals only draw power when needed.
   


