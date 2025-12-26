bkp=100
disp("Choose an option for the Rankine cycle")
disp("1: Ideal Rankine cycle")
disp("2: Ideal Rankine cycle with reheat")
disp("3: Ideal Regenerative Rankine cycle")
%disp("3:real rankine cycle")
x=input("")
%% Ideal no reheat
if x==1 
    disp("Specify if the operating conditions are temperature or pressure")
    disp("1:Pressure")
    disp("2:Temperature")
    y=input("")
    if y==1
        p1=input("Input the boiler pressure (kPa): ")/bkp
        p2=input("Input the condenser pressure (kPa): ")/bkp
        T3=input("Specify the turbine inlet temperature: ")
        h1=XSteam('hL_P',p2)
        v1=XSteam('vL_P',p2)
        h2=h1+v1*((p1-p2)*100)
        h3=XSteam("h_pt",p1,T3)
        s3=XSteam("s_pt",p1,T3)
        s4=s3
        sf4=XSteam('sL_p',p2)
        sg4=XSteam('sV_p',p2)
        x1=(s4-sf4)/(sg4-sf4)
        if x1>1
            h4=XSteam('h_ps',p2,s4)
            disp("The parameters indicate the steam at the turbine exit is still superheated, not a mixture")
        else
            hf4=XSteam('hL_p',p2)
            hg4=XSteam('hV_p',p2)
            h4=hf4+(x1*(hg4-hf4))
        end

        n=1-((h4-h1)/(h3-h2))
        qin=h3-h2
        qout=h4-h1
        win=h2-h1
        wout=h3-h4
        wnet=qin-qout
        mdot=input("Specify mass flow rate/ If you want eberything in kj/kg (skip flow rate) press enter")
        if isempty(mdot)
            disp("no mass flow rate specified all the values follwoing are in kJ/kg")
            disp(x1)
            disp(['Heat rejected = ', num2str(qout), ' kJ/kg']);
            disp(['Heat added =', num2str(qin), ' kJ/kg'])
            disp(['The work in is ', num2str(win), ' kJ/kg'])
            disp(['The work out is ', num2str(wout), ' kJ/kg'])
            disp(['The total net work produced is ', num2str(wnet), ' kJ/kg'])
            disp(['The efficiency is ', num2str(n*100), '%'])
        else 
            qinm=qin*mdot
            qoutm=qout*mdot
            winm=win*mdot
            woutm=wout*mdot
            wnetm=wnet*mdot

            disp(x1)
            disp(['Heat rejected =', num2str(qoutm), ' kJ/s']);
            disp(['Heat added ='', num2str(qinm), ' kJ/s'])
            disp(['The work in is ', num2str(winm), ' kJ/s'])
            disp(['The work out is ', num2str(woutm), ' kJ/s'])
            disp(['The total net work produced is ', num2str(wnetm), ' kJ/s'])
            disp(['The efficiency is ', num2str(n*100), '%'])
        end 

        disp(h2)
        disp(p1)

        %% plotting
        T = linspace(0, 1000, 500);
        sL = zeros(size(T));
        sV = zeros(size(T));
        for i = 1:length(T)
            sL(i) = XSteam('sL_T', T(i));   % saturated liquid entropy
            sV(i) = XSteam('sV_T', T(i));   % saturated vapour entropy
        end
        figure;
        plot(sL, T, 'b', 'LineWidth', 1.5); hold on;
        plot(sV, T, 'r', 'LineWidth', 1.5);
        xlabel('Entropy, s (kJ/kg·K)', 'FontSize', 12);
        ylabel('Temperature, T (°C)', 'FontSize', 12);
        title('T–s Diagram: Saturation Curve', 'FontSize', 14)
        grid on

        T1b=XSteam('Tsat_p',p2)
        S1b=XSteam('sL_p',p2)
        plot(S1b,T1b,'ko','MarkerFaceColor', 'k')
        text(S1b + 0.1, T1b, '1', 'FontSize', 12, 'FontWeight','bold');
        text(S1b + 0.3, T1b-15, sprintf('h1 = %.2f', h1),'FontSize', 8);

        T2b=XSteam('T_ph', p1, h2);
        S2b=S1b
        plot(S2b,T2b,'ko','MarkerFaceColor', 'k')
        text(S2b, T2b+ 25, '2', 'FontSize', 12, 'FontWeight','bold');
        text(S2b + 0.3, T2b+15, sprintf('h2 = %.2f', h2),'FontSize', 8);

        S3b=s3
        T3b=T3
        plot(S3b,T3b,'ko','MarkerFaceColor', 'k')
        text(S3b + 0.1, T3b, '3', 'FontSize', 12, 'FontWeight','bold');
        text(S3b + 0.3, T3b-15, sprintf('h3 = %.2f', h3),'FontSize', 8);
        

        S4b=s3
        T4b=T1b
        plot(S4b,T4b,'ko','MarkerFaceColor', 'k')
        text(S4b + 0.1, T4b, '4', 'FontSize', 12, 'FontWeight','bold');
        text(S4b + 0.3, T4b, sprintf('h4 = %.2f', h4),'FontSize', 8);

        S3b1=XSteam('sL_p',p1)
        T3b1=XSteam('Tsat_p',p1)
        S3b2=XSteam('sV_p',p1)
        T3b2=T3b1
       
        
        
       
        x=[S1b S2b S3b1 S3b2 S3b S4b S1b]
        y=[T1b T2b T3b1 T3b2 T3b T4b T1b]
        plot(x, y, 'k-o', 'LineWidth', 2, 'MarkerFaceColor', 'k')

      
        text(S1b+2.5, T1b+15, 'Condenser/ qout', 'FontSize', 12, 'FontWeight', 'bold')
        text(S3b1+2, T3b1+15, 'Boiler/ qin', 'FontSize', 12, 'FontWeight', 'bold')
        text(S3b+0.1, T3b-100, 'Turbine/ wout', 'FontSize', 12, 'FontWeight', 'bold')

       
  
    end

    if y==2
        T1=input("Input the operating boiler temperature: ") %higher temp
        T2=input("Input the operating condenser temperature: ")
        p1b=XSteam('pSat_T',T1)%higher press
        p2b=XSteam('pSat_T',T2)
        h1=XSteam('hL_P',p2b)
        v1=XSteam('vL_P',p2b)
        h2=h1+v1*((p1b-p2b)*100)
        h3=XSteam("hV_T",T1)
        s3=XSteam("sV_T",T1)
        s4=s3
        sf4=XSteam('sL_p',p2b)
        sg4=XSteam('sV_p',p2b)
        x1=(s4-sf4)/(sg4-sf4)
        if x1>1
            h4=XSteam('h_ps',p2b,s4)
            disp("The parameters indicate the steam at the turbine exit is still superheated, not a mixture")
        else
            hf4=XSteam('hL_p',p2b)
            hg4=XSteam('hV_p',p2b)
            h4=hf4+(x1*(hg4-hf4))
        end
%%%%%%%%%%
        n=1-((h4-h1)/(h3-h2))
        qin=h3-h2
        qout=h4-h1
        win=h2-h1
        wout=h3-h4
        wnet=qin-qout
        mdot=input("Specify mass flow rate/ If you want eberything in kj/kg (skip flow rate) press enter")
        if isempty(mdot)
            disp("no mass flow rate specified all the values follwoing are in kJ/kg")
            disp(x1)
            disp(['Heat rejected = ', num2str(qout), ' kJ/kg']);
            disp(['Heat added =', num2str(qin), ' kJ/kg'])
            disp(['The work in is ', num2str(win), ' kJ/kg'])
            disp(['The work out is ', num2str(wout), ' kJ/kg'])
            disp(['The total net work produced is ', num2str(wnet), ' kJ/kg'])
            disp(['The efficiency is ', num2str(n*100), '%'])
        else 
            qinm=qin*mdot
            qoutm=qout*mdot
            winm=win*mdot
            woutm=wout*mdot
            wnetm=wnet*mdot

            disp(x1)
            disp(['Heat rejected = ', num2str(qoutm), ' kJ/s']);
            disp(['Heat added =', num2str(qinm), ' kJ/s'])
            disp(['The work in is ', num2str(winm), ' kJ/s'])
            disp(['The work out is ', num2str(woutm), ' kJ/s'])
            disp(['The total net work produced is ', num2str(wnetm), ' kJ/s'])
            disp(['The efficiency is ', num2str(n*100), '%'])
        end 
        %% plotting
         T = linspace(0, 1000, 500);
        sL = zeros(size(T));
        sV = zeros(size(T));
        for i = 1:length(T)
            sL(i) = XSteam('sL_T', T(i));  
            sV(i) = XSteam('sV_T', T(i));  
        end
        figure;
        plot(sL, T, 'b', 'LineWidth', 1.5); hold on;
        plot(sV, T, 'r', 'LineWidth', 1.5);

        T1b=XSteam('Tsat_p',p2b)
        S1b=XSteam('sL_p',p2b)
        plot(S1b,T1b,'ko','MarkerFaceColor', 'k')
        text(S1b + 0.1, T1b, '1', 'FontSize', 12, 'FontWeight','bold');
        text(S1b + 0.3, T1b-15, sprintf('h1 = %.2f', h1),'FontSize', 8);


        T2b=XSteam('T_ph', p1b, h2);
        S2b=S1b
        plot(S2b,T2b,'ko','MarkerFaceColor', 'k')
        text(S2b, T2b + 25, '2', 'FontSize', 12, 'FontWeight','bold');
        text(S2b + 0.3, T2b+15, sprintf('h2 = %.2f', h2),'FontSize', 8);

        S3b=s3
        T3b=T3
        text(S3b2 + 0.1, T3b2, '3', 'FontSize', 12, 'FontWeight','bold');
        text(S3b2 + 0.45, T3b2, sprintf('h3 = %.2f', h3),'FontSize', 8);


        S4b=s3
        T4b=T1b
        plot(S4b,T4b,'ko','MarkerFaceColor', 'k')
        text(S4b + 0.2, T4b, '4', 'FontSize', 12, 'FontWeight','bold');
        text(S4b + 0.45, T4b, sprintf('h4 = %.2f', h4),'FontSize', 8);

        S3b1=XSteam('sL_p',p1b)
        T3b1=XSteam('Tsat_p',p1b)
        S3b2=XSteam('sV_p',p1b)
        T3b2=T3b1
       
        
        
        
        % plot(S3b1,T3b1,'ko','MarkerFaceColor', 'k')
        % plot(S3b2,T3b2,'ko','MarkerFaceColor', 'k')
        
        
        x=[S1b S2b S3b1 S3b2 S4b S1b]
        y=[T1b T2b T3b1 T3b2 T4b T1b]
        plot(x, y, 'k-o', 'LineWidth', 2, 'MarkerFaceColor', 'k')
        xlabel('Entropy, s (kJ/kg·K)', 'FontSize', 12);
        ylabel('Temperature, T (°C)', 'FontSize', 12);
        title('T–s Diagram: Saturation Curve', 'FontSize', 14)
        grid on

        text(S1b+2, T1b+15, 'Condenser/ qout', 'FontSize', 12, 'FontWeight', 'bold')
        text(S3b1+1, T3b1+15, 'Boiler/ qin', 'FontSize', 12, 'FontWeight', 'bold')
        text(S3b2+0.1, T3b2-100, 'Turbine/ wout', 'FontSize', 12, 'FontWeight', 'bold')

       
    end 
end 

%% reheating

if x==2
    b=input("Specify the first heating (boiler) pressure (kPa): ")/bkp %higher temp
    b1=input("Specify the condenser pressure (kPa): ")/bkp
    bt=input("Specify the temperature after the boiler: ")
    disp("How many reheating stages?")
    r=input("")
    i=1
    Pr = zeros(1, r+1); 
    Tr = zeros(1, r+1);
    while i<=r
        disp(['Enter the ', num2str(i),' reheat pressure (kPa):'])
        pr=input("")/bkp
        disp(['Enter the ', num2str(i),' reheat temperature:'])
        tr=input("")

        Pr(i)=pr
        Tr(i)=tr
        i=i+1
    end 
   
    disp(Pr)
    disp(Tr)
    h1r=XSteam('hL_P',b1)
    v1r=XSteam('vL_P',b1)
    h2r=h1r+v1r*((b-b1)*100)
    h3r=XSteam("h_pt",b,bt)
    s3r=XSteam("s_pt",b,bt)

    qin1=h3r-h2r

    H4r = zeros(1, r);  % enthalpies
    S4r = zeros(1, r);  % entropies

    for j=1:r+1
        pc=Pr(r)
        tc=Tr(r);
        if j==1
            sr=s3r
        else
            sr=XSteam("s_pt",pc,tc)
        end 
        if mod(j+1,2)==0
            srf=XSteam('sL_p',pc)
            srg=XSteam('sV_p',pc)
            x2=(sr-srf)/(srg-srf)
            hfr=XSteam('hL_p',pc)
            hgr=XSteam('hV_p',pc)
            h4r=hfr+(x2*(hgr-hfr))
        else
            h4r=XSteam("h_pt",pc,tc)
        end
        H4r(j) = h4r
        S4r(j)=sr
    end 
    disp(H4r)
    disp(S4r)
    sfi=S4r(r+1)
    disp(sfi)
    for z=1:2:r+1
         h1p=H4r(z)
         h2p=H4r(z+1)
         qin2=h2p-h1p
       

    end 
    hheat=H4r(r+1)
    disp(hheat)

   

    sff=XSteam('sL_p',b1)
    sgf=XSteam('sV_p',b1)
    x3=(sfi-sff)/(sgf-sff)
    hff=XSteam('hL_p',b1)
    hgf=XSteam('hV_p',b1)
    hfinal=hff+(x3*(hgf-hff))

    qout=hfinal-h1r
    qin=qin1+qin2
    wturb=hheat-hfinal;
    wcomp=h2r-h1r
    wnet=qin-qout
    n=1-(qout/qin)
    mdot=input("Specify mass flow rate/ If you want eberything in kj/kg (skip flow rate) press enter")
    if isempty(mdot)
        disp("no mass flow rate specified all the values follwoing are in kJ/kg")
        disp(['Heat rejected = ', num2str(qout), ' kJ/kg']);
        disp(['Heat added =', num2str(qin), ' kJ/kg'])
        disp(['The work in is ', num2str(wcomp), ' kJ/kg'])
        disp(['The work out is ', num2str(wturb), ' kJ/kg'])
        disp(['The total net work produced is ', num2str(wnet), ' kJ/kg'])
        disp(['The efficiency is ', num2str(n*100), '%'])
    else 
        qinm=qin*mdot
        qoutm=qout*mdot
        winm=wcomp*mdot
        woutm=wturb*mdot
        wnetm=wnet*mdot
        disp(['Heat rejected = ', num2str(qoutm), ' kJ/s']);
        disp(['Heat added =', num2str(qinm), ' kJ/s'])
        disp(['The work in is ', num2str(winm), ' kJ/s'])
        disp(['The work out is ', num2str(woutm), ' kJ/s'])
        disp(['The total net work produced is ', num2str(wnetm), ' kJ/s'])
        disp(['The efficiency is ', num2str(n*100), '%'])
    end 
    %% Plotting
    T = linspace(0, 1000, 1000);
    sL = zeros(size(T));
    sV = zeros(size(T));
    for i = 1:length(T)
        sL(i) = XSteam('sL_T', T(i));   % saturated liquid entropy
        sV(i) = XSteam('sV_T', T(i));   % saturated vapour entropy
    end
    figure;
    plot(sL, T, 'b', 'LineWidth', 1.5); hold on;
    plot(sV, T, 'r', 'LineWidth', 1.5);
    xlabel('Entropy, s (kJ/kg·K)', 'FontSize', 12);
    ylabel('Temperature, T (°C)', 'FontSize', 12);
    title('T–s Diagram: Saturation Curve', 'FontSize', 14)
    grid on

    T1z=XSteam('Tsat_p',b1)
    S1z=XSteam('sL_p',b1)
    plot(S1z,T1z,'ko','MarkerFaceColor', 'k')
    text(S1z + 0.1, T1z, '1', 'FontSize', 12, 'FontWeight','bold');
    text(S1z + 0.3, T1z-15, sprintf('h1 = %.2f', h1r),'FontSize', 8);


    T2z=XSteam('T_ph', b, h2r)
    S2z=S1z
    plot(S2z,T2z,'ko','MarkerFaceColor', 'k')
    text(S2z, T2z+ 25, '2', 'FontSize', 12, 'FontWeight','bold');
    text(S2z + 0.3, T2z+15, sprintf('h2 = %.2f', h2r),'FontSize', 8);

    T3z=bt
    S3z=s3r
    plot(S3z,T3z,'ko','MarkerFaceColor', 'k')
    text(S3z, T3z+ 25, '3', 'FontSize', 12, 'FontWeight','bold');
    text(S3z - 2, T3z, sprintf('h3 = %.2f', h3r),'FontSize', 8);

    k=3
    xo=zeros(1,2*r)
    yo=zeros(1,2*r)

     
    for z=1:2*r
        sz=S4r(z)
        hz=H4r(z)
        if mod(z,2) == 1
            P=Pr(z)
            h=H4r(z)
            Tz = XSteam('T_ph', P, h)
        else 
            Tz=Tr(z-1)
        end 
        plot(sz,Tz,'ko','MarkerFaceColor', 'k') 
        text(sz + 0.1, Tz + 15, num2str(z + 3), 'FontSize', 12, 'FontWeight','bold')
        if mod(z,2) == 1
            text(sz - 0.1, Tz - 15, sprintf('h%i = %.2f', z+3, hz),'FontSize', 8);
        else
            text(sz + 0.2, Tz - 10, sprintf('h%i = %.2f', z+3, hz),'FontSize', 8);
        end

        xo(z)=sz
        yo(z)=Tz
        k=k+1
    end
    plot(xo, yo, 'k-', 'LineWidth', 2);
    xh=[S3z xo(1)]
    yh=[T3z yo(1)]
    plot(xh, yh, 'k-', 'LineWidth', 2);
    
    Tlast=T1z
    Slast=sfi
    plot(Slast,Tlast,'ko','MarkerFaceColor', 'k')
    text(Slast, Tlast+ 25, num2str(k + 1), 'FontSize', 12, 'FontWeight','bold');
    text(Slast + 0.25, Tlast, sprintf('h%i = %.2f', k+1, hfinal),'FontSize', 8);

    S3z1=XSteam('sL_p',b)
    T3z1=XSteam('Tsat_p',b)
    S3z2=XSteam('sV_p',b)
    T3z2=T3z1

    x=[S1z S2z S3z1 S3z2 S3z]
    y=[T1z T2z T3z1 T3z2 T3z];
    plot(x, y, 'k-o', 'LineWidth', 2, 'MarkerFaceColor', 'k')
    xt=[Slast S1z ]
    yt=[Tlast T1z ]
    plot(xt, yt, 'k-o', 'LineWidth', 2, 'MarkerFaceColor', 'k')

    xc=[xo(2*r) Slast]
    yc=[yo(2*r) Tlast]
    plot(xc, yc, 'k-', 'LineWidth', 2);

    text(S1z+2.5, T1z+15, 'Condenser/ qout', 'FontSize', 12, 'FontWeight', 'bold')
    text(S3z1+.5, T3z1+15, 'Boiler/ qin', 'FontSize', 12, 'FontWeight', 'bold')
    text(S3z+2, T3z-125, 'Turbine/ wout', 'FontSize', 12, 'FontWeight', 'bold')
end

%% Regenrative
if x==3
    p1=input("Input the boiler pressure (kPa): ")/bkp
    p2=input("Input the condenser pressure (kPa): ")/bkp
    p3=input("Input the bleed / feedwater-heater pressure (kPa): ")/bkp
    T=input("Specify the turbine inlet temperature: ")

    h1=XSteam('hL_P',p2)
    v1=XSteam('vL_P',p2)
    h2=h1+v1*((p3-p2)*100)
    h3=XSteam('hL_P',p3)
    v3=XSteam('vL_P',p3)
    h4=h3+v3*((p1-p3)*100)
    h5=XSteam("h_pt",p1,T)
    s5=XSteam("s_pt",p1,T)
    s6=s5
    s7=s6
    h6=XSteam('h_ps',p3,s6)
    T6=XSteam('T_ps',p3,s6)
    sf4=XSteam('sL_p',p2)
    sg4=XSteam('sV_p',p2)
    x1=(s7-sf4)/(sg4-sf4)
    if x1>1
        h4=XSteam('h_ps',p2,s4)
        disp("The parameters indicate the steam at the turbine exit is still superheated, not a mixture")
    else
        hf7=XSteam('hL_p',p2)
        hg7=XSteam('hV_p',p2)
        h7=hf7+(x1*(hg7-hf7))
    end

    y=(h3-h2)/(h6-h2)
    qin=h5-h4
    qout=(1-y)*(h7-h1)
    n=1-(qout/qin)
    wout=(h5-h6)+((1-y)*(h6-h7))
    win=(1-y)*(v1*((p3-p2)*100))+(v3*((p1-p3)*100))
    wnet=qin-qout
    mdot=input("Specify mass flow rate/ If you want eberything in kj/kg (skip flow rate) press enter")
    if isempty(mdot)
        disp("no mass flow rate specified all the values follwoing are in kJ/kg")
        disp(x1)
        disp(['Heat rejected = ', num2str(qout), ' kJ/kg']);
        disp(['Heat added =', num2str(qin), ' kJ/kg'])
        disp(['The work in is ', num2str(win), ' kJ/kg'])
        disp(['The work out is ', num2str(wout), ' kJ/kg'])
        disp(['The total net work produced is ', num2str(wnet), ' kJ/kg'])
        disp(['The efficiency is ', num2str(n*100), '%'])
    else 
        qinm=qin*mdot
        qoutm=qout*mdot
        winm=win*mdot
        woutm=wout*mdot
        wnetm=wnet*mdot

        disp(x1)
        disp(['Heat rejected =', num2str(qoutm), ' kJ/s']);
        disp(['Heat added ='', num2str(qinm), ' kJ/s'])
        disp(['The work in is ', num2str(winm), ' kJ/s'])
        disp(['The work out is ', num2str(woutm), ' kJ/s'])
        disp(['The total net work produced is ', num2str(wnetm), ' kJ/s'])
        disp(['The efficiency is ', num2str(n*100), '%'])
    end 
    %% plotting
    T1 = linspace(0, 1000, 500);
    sL = zeros(size(T1));
    sV = zeros(size(T1));
    for i = 1:length(T1)
        sL(i) = XSteam('sL_T', T1(i));   % saturated liquid entropy
        sV(i) = XSteam('sV_T', T1(i));   % saturated vapour entropy
    end
    figure;
    plot(sL, T1, 'b', 'LineWidth', 1.5); hold on;
    plot(sV, T1, 'r', 'LineWidth', 1.5);
    xlabel('Entropy, s (kJ/kg·K)', 'FontSize', 12);
    ylabel('Temperature, T (°C)', 'FontSize', 12);
    title('T–s Diagram: Saturation Curve', 'FontSize', 14)
    grid on

    T1b=XSteam('Tsat_p',p2)
    s1b=XSteam('sL_p',p2)
    plot(s1b,T1b,'ko','MarkerFaceColor', 'k')
    text(s1b + 0.1, T1b, '1', 'FontSize', 12, 'FontWeight','bold');
    text(s1b + 0.3, T1b-15, sprintf('h1 = %.2f', h1),'FontSize', 8);


    T2b=XSteam('T_ph', p3, h2)
    s2b=s1b
    plot(s2b,T2b,'ko','MarkerFaceColor', 'k')
    text(s2b + 0.1, T2b + 25, '2', 'FontSize', 12, 'FontWeight','bold');
    text(s2b + 0.3, T2b+15, sprintf('h2 = %.2f', h2),'FontSize', 8);

    T3b=XSteam('Tsat_p',p3)
    s3b=XSteam('sL_p',p3)
    plot(s3b,T3b,'ko','MarkerFaceColor', 'k')
    text(s3b + 0.1, T3b, '3', 'FontSize', 12, 'FontWeight','bold');
    text(s3b + 0.3, T3b-15, sprintf('h3 = %.2f', h3),'FontSize', 8);
    

    T4b=XSteam('T_ph', p1, h4)
    s4b=s3b
    plot(s4b,T4b,'ko','MarkerFaceColor', 'k')
    text(s4b + 0.1, T4b + 25, '4', 'FontSize', 12, 'FontWeight','bold');
    text(s4b + 0.3, T4b+15, sprintf('h4 = %.2f', h4),'FontSize', 8);

    T5b=T
    s5b=s5
    plot(s5b,T5b,'ko','MarkerFaceColor', 'k')
    text(s5b + 0.1, T5b, '5', 'FontSize', 12, 'FontWeight','bold');
    text(s5b + 0.3, T5b-15, sprintf('h5 = %.2f', h5),'FontSize', 8);
    
    T6b=XSteam('T_ph', p3, h6)
    s6b=s5b
    plot(s6b,T6b,'ko','MarkerFaceColor', 'k')
    text(s6b + 0.1, T6b, '6', 'FontSize', 12, 'FontWeight','bold');
    text(s6b + 0.3, T6b, sprintf('h6 = %.2f', h6),'FontSize', 8);

    T7b=T1b
    s7b=s6b
    plot(s7b,T7b,'ko','MarkerFaceColor', 'k')
    text(s7b + 0.1, T7b, '7', 'FontSize', 12, 'FontWeight','bold');
    text(s7b + 0.3, T7b, sprintf('h7 = %.2f', h7),'FontSize', 8);

    s5b1=XSteam('sL_p',p1)
    T5b1=XSteam('Tsat_p',p1)
    s5b2=XSteam('sV_p',p1)
    T5b2=T5b1

    s6b1=XSteam('sV_p',p3)
    T6b1=T3b


    x=[s1b s2b s3b s4b s5b1 s5b2 s5b s6b s7b s1b]
    y=[T1b T2b T3b T4b T5b1 T5b2 T5b T6b T7b T1b]

    x0=[s6b s6b1 s3b]
    y0=[T6b T6b1 T3b]
    plot(x, y, 'k-o', 'LineWidth', 2, 'MarkerFaceColor', 'k')
    plot(x0, y0, 'k-o', 'LineWidth', 2, 'MarkerFaceColor', 'k')

    text(s1b+2.5, T1b+30, 'Condenser/ qout', 'FontSize', 12, 'FontWeight', 'bold')
    text(s5b1, T5b1-20, 'Boiler/ qin', 'FontSize', 12, 'FontWeight', 'bold')
    text(s5b+0.1, T5b-150, 'Turbine/ wout', 'FontSize', 12, 'FontWeight', 'bold')

end 