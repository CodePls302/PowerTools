Using the Three light bulb test simulator
Dave Bowen, ENEE 473, Spring 2018

To run the program
1. place both the LBTestSimulator.m and LBTestSimulator.fig files into a directory you can access from Matlab.
2. In Matlab, navigate to the directory into which you placed the LBTestSimulator files.
3. Type "LBTestSimulator" into the command line. The program window should appear ready for use. 

Using the program
1. Modify the SG voltage parameters and the grid voltage parameters.
2. Hit "Simulate". The program should begin to step theough the simulation at near realtime. 
After 2 periods of the beat frequency, the actual graphics frequency will appear in the staus bar.
3. The simulation will continue to run until the "Stop" button is pressed. When the program has finished the last loop iteration,
it will stop and update the status bar to read "Stopped" with a red background.
4. To change votlage parameters, the simulation will need to be stopped and started again before the changes will take effect.
5. The displayed frequency is filtered to allow only up to 25 Hz. This can be changed within the code.