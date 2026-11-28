filename = 'C:\Users\HP\OneDrive - The University of Texas at Dallas\Desktop\handout lab7.m4a';
signal   = audioread(filename);
wavFileName = 'C:\Users\HP\OneDrive - The University of Texas at Dallas\Desktop\handout lab7.wav';
audiowrite(wavFileName, signal, 48000);