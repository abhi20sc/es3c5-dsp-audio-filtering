function Answers = dsp_lab()
%% ES3C5 lab submission template v2.0
%
% Please DO NOT change this header
% Please DO NOT change any code in this top-level function
% Please DO NOT change function or subfunction arguments (Input OR Output)
% DO Change function name above to u<ID>_lab(), where <ID> is your student #

% ES3C5 2025-2026 Lab Assignment
% Module Leader: Viji Ahanathapillai
% Modify the SUBFUNCTIONS below with the code needed to determine or
% demonstrate the answers requested.

% See the Briefing Sheet for full instructions.

% Initialise answer structure
Answers = [];

%% Template call (dummy)
Q0();

%% Remaining Calls
Answers.Q1 = Q1Fun();
Answers.Q2 = Q2Fun();
Answers.Q3 = Q3Fun();


end

%% Template Question on hypotenuse length
% This subfunction is a sample to demonstrate what is expected for comments
function c0 = Q0()
% Please DO NOT change function arguments (input OR output)
% Assign answer to c0 (double value)

% Define triangle lengths
a0 = 2; % 1st side
b0 = 1; % 2nd side

% Find length of hypothenuse
c0 = sqrt(a0^2 + b0^2); % Pythagorean theorem to find 3rd side

end

%%
%%%%%%%%%%%%%%%%%%% Start Modifying Below %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%% Q1 Audio Signal Processing
% Figures created must be labelled and copied to u<ID>_lab.docx
function Q1 = Q1Fun()
% Please DO NOT change function arguments above (input OR output)
% You must call a plotting function but you can label it manually.

    % Initialising outputs to guarantee they exist (unless you delete them)
    % Please DO NOT modify or move the code below
    
    Q1.audioInput =[];% Q1 part (a)
    Q1.noiseSignal=[];% Q1 part (b)
    Q1.audioNoisy = []; % Q1 part (b)
    Q1.FFTNoisy = []; % Q1 part (b)

    Q1.h = []; % Q1 part (c)
    Q1.filteredAudio = []; % Q1 part (c)
    Q1.audioCustom = []; % Q1 part (d)

    % Please DO NOT modify or move the code above
    
    %% Start your Q1 code here
    % DO NOT REMOVE OR MOVE THIS IF STATEMENT
    % WRITE YOUR CODE INSIDE THIS IF STATEMENT
    if exist('dsp_lab_Audio.mat', 'file') == 2 ... % Update with your student ID
        load('dsp_lab_Audio.mat', 'audioRaw') % Update with your student ID
        
        % Q1 part (a) - assigning the recorded audio data to the Q1 variable
         Q1.audioInput = audioRaw; 
    
        % Q1 part (b)
        fs = 22050; % initializing sampling frequency (Hz)
        n1 = 310; % initializing the noise frequency
        N = length(Q1.audioInput); % Calculating the length of the audio provided

        % Creating a time vector based on the length of the audio 
        t = (0:N-1)' / fs;

        % Generating a sinusoidal noise signal and assigning to a Q1 variable
        Q1.noiseSignal=sin(2*pi*n1*t);
       
        % Creating a new signal which is the recorded audio with noise
        Q1.audioNoisy = Q1.audioInput + Q1.noiseSignal; 
    
        % Calculating the Fast Fourier Transform for the newly created
        % noisy audio signal
        Q1.FFTNoisy = fft(Q1.audioNoisy); 
    
        figure;
        
        % Frequency axis  calculated using the kth sample frequency formula
        faxis = (0:N-1) * (fs/N);

        % getting the absolute value in order to get the magnitude 
        FFTmag = abs(Q1.FFTNoisy);

        % plotting the magnitude spectrum with a stem plot as it is easier to visualise
        grid on;
        stem(faxis, FFTmag);
        legend('Noisy signal FFT magnitude')
        xlim([0 22050]);
        xlabel('Frequency (Hz)');
        ylabel('Magnitude');
        title({'Magnitude Spectrum of FFT Output ', 'Question 1(b)(iv)'});
    
        % plotting a zoomed version along the X-axis to label the largest noise frequency and see it more clearly
        figure;
        grid on;
        stem(faxis, FFTmag);
        legend('Noisy signal FFT magnitude')
        xlim([0 500]);
        text(80, 30000,'Largest Frequency is 310 Hz =>', 'VerticalAlignment','middle'); % labelling the largest frequency
        xlabel('Frequency (Hz)');
        ylabel('Magnitude');
        title({'Magnitude Spectrum of FFT Output - Labelled & Zoomed In ', 'Question 1(b)(iv)'});

         %Q1 part (c)
    
        f1 = 280;  % Lower StopBand Edge
        f2 = 340;  % Upper StopBand Edge               
        
        % Normalising the edges with Nyquist Frequency for both edges
        Wn1 = f1 / (fs/2); 
        Wn2 = f2 / (fs/2);     
        

        M  = 1000; % the FIR order

        % This is the band-stop FIR being implemented with the arguements
        % being the order, the normalised frequencies and the type of FIR
        % filter
        Q1.h = fir1(M, [Wn1, Wn2], 'stop');
    
        %plotting a frequency response based on this
        figure;
        % generating 4096 values of omega across 0 and pi to generate a smooth response
        w = linspace(0, pi, 4096);

        % Calculating the freq response and angular frequency
        % with Impulse response and omega (it is 1 for denominator as it is FIR filter)
        [H, w_out] = freqz(Q1.h, 1, w);
        f = (w_out / (2*pi)) * fs;        % converting rads/s to Hz
        magdB = 20*log10(abs(H));          % converting to dB magnitude from Hz

        % plotting the frequency response
        grid on;
        plot(f,magdB);
        xlim([0 fs/2]);
        ylim([-50 5]); 
        xlabel('Frequency (Hz)');
        ylabel('Magnitude (dB)');
        title({'Frequency Response Plot', 'Question 1(c)(iii)'});
        hold on;

        % process of displaying the frequency cutoffs
        ymax = ylim;
        plot([f1 f1], ymax, 'r--');
        plot([f2 f2], ymax, 'g--');
        legend('Frequency plot', 'StopBand lower edge: 280Hz', 'StopBand upper edge: 340 Hz');
        hold off;

        % used to zoom in and provide a better perspective on the cutoff
        % limiting x between 0 and 500 for this instance
        figure;
        grid on;
        plot(f,magdB);
        xlim([0 500]);
        ylim([-50 5]); 
        xlabel('Frequency (Hz)');
        ylabel('Magnitude (dB)');
        title({'Frequency Response Plot- ZOOMED IN', 'Question 1(c)(iii)'});
        hold on;
        ymax = ylim;
        xline(f1, '--r', 'Stop Band Lower Edge: 280Hz');
        xline(f2, '--k', 'Stop Band Upper Edge: 340Hz');

        hold off;
    
        % used to filter the noise audio with the help of the impulse response
        Q1.filteredAudio = filter(Q1.h, 1, Q1.audioNoisy); 
        
        % getting FFT & Magnitude for the previously created noisy audio and filtered audio
        FFTnoisy = fft(Q1.audioNoisy);
        FFTfiltered = fft(Q1.filteredAudio);
        magNoisy = abs(FFTnoisy);
        magFiltered = abs(FFTfiltered);
    
        % plotting both the noisy and filtered signal to show the impact of the filtering to the noisy audio
        figure;
        grid on;
        plot(faxis, magNoisy);
        hold on;
        plot(faxis, magFiltered);
        hold off;
        xlim([0 fs/2]);
        xlabel('Frequency (Hz)');
        ylabel('Magnitude');
        title({'Noisy vs Filtered Signal plot', '1(c)(vi)'});
        legend('Noisy signal', 'Filtered signal');
    
         % Q1 part (d) - Applying an echo effect
        delay_s = 0.25;             % echo delay (seconds) 
        alpha = 0.3;                % echo strength
        
        D = round(delay_s * fs);    % delay in terms of samplesamples
        x = Q1.audioInput;
        N_echo = length(x);         % calculating the length of the audio signal
        
        y = zeros(N_echo,1);
        y(:) = x(:);                % initalise the signal with same length
        
        for n = (D+1):N_echo             % ensures (n-D) is a positive integer ( as mentioned in the briefing)
            y(n) = y(n) + alpha * x(n-D); % the equation to calculate the echo signals
        end
    
        Q1.audioCustom = y;         % echo_audio assigned to Q1.variable
    
        % creating a time vector based on number of samples
        t_echo = (0:N_echo-1)/fs;  

        % plotting the both the original and the echo audio here
        figure;
        grid on;
        plot(t_echo, y, '--');
        hold on;
        plot(t_echo, x, '--');
        hold off;
        
        xlabel('Time (s)');
        ylabel('Amplitude');
        title({'Original Audio and Echo Audio Compared', 'Question 1(d)(ii)'});
        legend( 'Processed signal (echo)', 'Original signal');
            
    end

end

%% Q2 Filter Design
% Figures created must be labelled and copied to u<ID>_lab.docx
function Q2 = Q2Fun()
% Please DO NOT change function arguments above (input OR output)
% You must call a plotting function but you can label it manually.

    % Initialising outputs to guarantee they exist (unless you delete them)
    % Please DO NOT modify code below
    
    Q2.filterOrder = []; % Q2 part (a)
    Q2.a = []; % Q2 part (a)
    Q2.b = []; % Q2 part (a)
    
    % Please DO NOT modify code above
    
    %% Start your Q2 code here
    % DO NOT REMOVE OR MOVE THIS IF STATEMENT
    % WRITE YOUR CODE INSIDE THIS IF STATEMENT
    if exist('dsp_lab_Audio.mat', 'file') == 2  % Update with your student ID
        load('dsp_lab_Audio.mat', 'audioRaw') % Update with your student ID
        
        % Q2 part a 

        %initialising the values provided in the text documents
        Fs = 950; % sampling frequency (Hz)
        fc = 95; % passband cutoff frequency (Hz)
        fsb = 133; % stopband starting frequency(Hz)
        rp = 0.5; % passband ripple
        As = 42; % Stopband attenuation requiremtn (dB)

        %Opted to go with Chebyshev Filter
        
        % Calculating the normalised frequencies with Nyquist frequency 
        Fn = Fs/2;
        Wp = fc/Fn; % normalised pass band frequency
        Ws = fsb/Fn; % normalised stop band edge

        % Identifying the filter order and normalised cut off frequency based on the requirements given
        [n, Wn] = cheb1ord(Wp,Ws, rp, As);
        
        % Determining the numerator and denominator coefficients for the filter
        [b, a] = cheby1(n, rp, Wn, "low");

        % assigingin the calculated values into the Q2 variables
        Q2.filterOrder = n;
        Q2.b = b;
        Q2.a = a;
        
        % Q2 part b
        figure;
        
        % gaining the transfer function based on the  values calculated and
        % the sampling frequency
        [H, f] = freqz(Q2.b, Q2.a, 1024, Fs);

        %plotting the magnitude response and the phase response for this system
        subplot(2,1,1)
        plot(f, 20*log10(abs(H)));
        grid on;
        xlabel('Frequency (Hz)');
        ylabel('Magnitude (dB)');
        title({'Magnitude Response ', 'Question 2(b)(i)'});
        hold on;
        % labelling the cutoff and sstop band frequencies
        xline(95, '--r', 'f_c = 95 Hz');
        xline(133, '--k', 'f_{sb} = 133 Hz');
        text(150, -350, 'Attenuation @ 133 Hz ≈ 48.4 dB ');

        hold off;
        
        % unwrap function is used inorder to portray the data continously
        subplot(2,1,2);
        plot(f, unwrap(angle(H)));
        grid on;
        xlabel('Frequency (Hz)');
        ylabel('Phase (rad)');
        title({'Phase Response ', 'Question 2(b)(i)'});
    end
   
end

%% Q3 Estimating Unknown Signal
function Q3 = Q3Fun()
% Please DO NOT change function arguments (input OR output)

    % Initialising outputs to guarantee they exist (unless you delete them)
    % Please DO NOT modify code below
    Q3.Obs = []; % Q3 part (a)

    Q3.param = []; % Q3 part (b)

    Q3.yHat = []; % Q3 part (c)

    Q3.mse = []; % Q3 part (d)

    Q3.yFFT = []; % Q3 part (e)
    Q3.fRange = []; % Q3 part (e)
    Q3.yHatFFT = []; % Q3 part (e)
    % Please DO NOT modify code above
%%
    % DO NOT REMOVE THIS IF STATEMENT
    % WRITE YOUR CODE INSIDE THIS IF STATEMENT
    if exist('dsp_lab_signals.mat', 'file') == 2
        load('dsp_lab_signals.mat', 'P')
        
        % part a 
        Ts3 = 0.045; % sampling interval
        N = length(P); % length of the pressure signal P 
        t = (0:N-1)' * Ts3; % creating a time vector based on the length of P  
    
        % creating each of the columns of the observation matrix 
        theta1 = 1 - exp(-0.19*t); % multiplies with A3 term
        theta2 = exp(-0.24*t) .* cos(14.16*t); % multiplies with B3 term
        theta3 = sin(47.20*t); % multiplies with C3 term
    
        Q3.Obs = [theta1, theta2, theta3]; 

        % part b 
        
        % estimating the parameters using the least squares method
        Q3.param = Q3.Obs\P; 

        %part c
        
        % using the estimated parameters and multiplying wit parameters 
        % to get estimated values for the pressure signals
        Q3.yHat = Q3.Obs*Q3.param;

        %part d 
        
        % calculating the difference between the actual and estimated value
        % to find the mean squared error in estimation
        error = P-Q3.yHat;
        Q3.mse = mean(error.^2);

        % part e

        % compute the double sided FFT for the original and estimated values
        
        Q3.yFFT = fftshift(fft(P));
        Q3.yHatFFT = fftshift(fft(Q3.yHat));
        
        Ts3 = 0.045;
        Fs3 = 1/Ts3; % getting sampling frequency

        N = length(P);

        % frequency vector calculated with the length of p (based around a
        % center of 0)
        Q3.fRange = (-N/2:(N/2)-1)' * (Fs3/N); 

        % creating an index value to limit the range from 0 to fs3
        idx = (Q3.fRange >= 0) & (Q3.fRange <= Fs3);

        % Known peak frequencies from model (rad/s -> Hz)
        f1 = 14.16 / (2*pi);   % the cos term in the equation
        f2 = 47.20 / (2*pi); % the sine term in the equation

        % plot the values for the magnitude against the frequency from 0 to fs3 
        figure;
        plot(Q3.fRange(idx), abs(Q3.yFFT(idx)));
        hold on;
        plot(Q3.fRange(idx), abs(Q3.yHatFFT(idx)));
        grid on;
        xlabel('Frequency (Hz)');
        ylabel('Magnitude');
        title({'FFT Magnitude Spectra: Measured vs Predicted', 'Question 3(e)(iv)'});
        legend('FFT(P)', 'FFT(Yhat{P})');
        xlim([0 Fs3]);

        % this to mark the oscillation peaks indicated by the model
        xline(f1, '--', 'Peak 1 (2.25 Hz)', 'HandleVisibility','off');
        xline(f2, '--', 'Peak 2 (7.51 Hz)', 'HandleVisibility','off');


    end
end


