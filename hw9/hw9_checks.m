%% Exercise 1
P = {[1 1j 0; -1j 2 1; 0 1 4], [1 1j; -1j 1], ...
     [0 2; 2 0], [-1 1; 1 -2]};
for i = 1:4
    disp(eig(P{i}))
end

%% Exercise 3
A = [3 0 1; 1 0 3];
[U,S,V] = svd(A)
A_check = U*S*V'
Uh = [1 1;1 -1]/sqrt(2);
Vh = [1 1 0;0 0 sqrt(2);1 -1 0]/sqrt(2);
assert(norm(A-A_check,'fro')<1e-12)
assert(norm(S-[4 0 0;0 2 0],'fro')<1e-12)
assert(norm(A-Uh*S*Vh','fro')<1e-12)

%% Exercise 9
A = [0 0 1 0; 0 0 0 1; -1/3 2/3 0 0; 2/3 -1/3 0 0];
B = [0 0; 0 0; 2/3 -1/3; -1/3 2/3];
K = [-4 -3 -6 -3; -3 -4 -3 -6];
rank([B A*B])
sort(eig(A+B*K)).'
assert(norm(A+B*K-[0 0 1 0;0 0 0 1;-2 0 -3 0;0 -2 0 -3])<1e-12)

% Exercise 9: continuous closed-loop response, x = [q1;q2;dq1;dq2].
x0 = [1; -0.8; 0.6; -0.4];
Acl = A+B*K;
[t9,x9] = ode45(@(~,x) Acl*x,linspace(0,8,801),x0, ...
    odeset('RelTol',1e-10,'AbsTol',1e-12));
assert(norm(x9(end,:)'-expm(8*Acl)*x0,inf)<1e-9)
fprintf('x(8) = [% .8f % .8f % .8f % .8f]\n',x9(end,:))
fig9 = figure('Visible','off','Color','w','Position',[80 80 970 290]);
tiledlayout(1,2,'TileSpacing','compact','Padding','compact')
names9 = {{'$q_1$','$q_2$'},{'$\dot{q}_1$','$\dot{q}_2$'}};
labels9 = {'Position','Velocity'};
for p = 1:2
    ax9 = nexttile;
    hold on
    yline(0,'-','Color',[.55 .58 .6],'HandleVisibility','off')
    plot(t9,x9(:,2*p-1),'-','Color',[.02 .32 .53],'LineWidth',2.6)
    plot(t9,x9(:,2*p),'--','Color',[.79 .29 .08],'LineWidth',2.6)
    set(ax9,'FontSize',15,'XLim',[0 8],'XTick',0:2:8)
    grid on
    xlabel('Time (s)'); ylabel(labels9{p})
    legend(names9{p},'Interpreter','latex','Location','northeast', ...
        'Orientation','horizontal','Box','off','FontSize',16)
end
exportgraphics(fig9,fullfile(fileparts(mfilename('fullpath')),'hw9-states.pdf'),'ContentType','vector')
close(fig9)

%% Exercise 10: continuous plant, sampled feedback
A = diag([1 -1]); B = [1;2];
a = exp(1); b = exp(-1);
Ad = diag([a b]); Bd = [a-1;2*(1-b)];
K = [-a^2/(a-1), b^2/(2*(1-b))]/(a-b);
F = Ad+Bd*K;
assert(norm(F^2,'fro')<1e-12)
fprintf('K = %.10f %.10f, norm(F^2) = %.3g\n',K,norm(F^2,'fro'))
X = zeros(2,4); X(:,1) = [1;-1];
t = []; y = []; u = zeros(1,3);
opt = odeset('RelTol',1e-12,'AbsTol',1e-14);
for k = 1:3
    u(k) = K*X(:,k);
    [tk,yk] = ode45(@(~,x) A*x+B*u(k), ...
        linspace(k-1,k,201),X(:,k),opt);
    X(:,k+1) = yk(end,:)';
    t = [t;tk]; y = [y;yk];
end
disp([X;u K*X(:,4)])
fprintf('norm(x(2)) = %.3e\n',norm(X(:,3)))
assert(max(vecnorm(X(:,3:4)))<1e-9)
fig = figure('Visible','off','Color','w','Position',[80 80 840 480]);
tiledlayout(2,1,'TileSpacing','compact','Padding','compact')
c = [0.02 0.32 0.53;0.79 0.29 0.08];
nexttile
hold on
for i = 1:2
    h(i) = plot(t,y(:,i),'Color',c(i,:),'LineWidth',2);
    plot(0:3,X(i,:),'o','Color',c(i,:),'MarkerFaceColor','w','LineWidth',1.5)
end
ylabel('State')
legend(h,{'x_1','x_2'},'Location','southeast','Orientation','horizontal','Box','off','AutoUpdate','off')
nexttile
stairs(0:3,[u K*X(:,4)],'LineWidth',2,'Color',[0.03 0.43 0.37])
ylabel('Input u(t)'); xlabel('Time (s)')
for ax = findall(fig,'Type','axes')'
    set(ax,'FontSize',12,'XLim',[0 3],'XTick',0:0.5:3)
    grid(ax,'on')
    xline(ax,2,'--','Color',[.25 .25 .25])
end
exportgraphics(fig,fullfile(fileparts(mfilename('fullpath')),'hw9-zoh.pdf'),'ContentType','vector')
close(fig)

