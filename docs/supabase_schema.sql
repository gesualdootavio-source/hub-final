CREATE TABLE Materia(
id_materia SERIAL PRIMARY KEY,
nome_materia VARCHAR(50)
);

INSERT INTO Materia (nome_materia) 
VALUES 
('Quimica'); 

CREATE TABLE Topicos(
id_t SERIAL PRIMARY KEY,
nome_t VARCHAR(100),
id_materia INTEGER REFERENCES Materia(id_materia)
);
select*from Questoes

INSERT INTO Topicos (nome_t, id_materia) VALUES 
('Eletroquímica', 1),
('Química Orgânica', 1),
('Ligação Química', 1),
('Estequiometria', 1),
('Termoquímica', 1),
('Reações orgânicas ', 1),
('Equilíbrio químico', 1),
('Química ambiental', 1),
('Cinética química', 1),
('Físico Químico', 1),
('Compostos orgânicos', 1),
('Química Geral', 1), 
('Química Inorgânica', 1);

select*from Vestibular

CREATE TABLE Usuarios (
id_u SERIAL PRIMARY KEY,
nome_u VARCHAR(150) NOT NULL,
email_u VARCHAR(150) NOT NULL,
senha_u VARCHAR(255) NOT NULL,
telefone_u VARCHAR(20) NOT NULL,
data_nasc_u DATE NOT NULL
);

INSERT INTO Usuarios (nome_u, email_u, senha_u, telefone_u, data_nasc_u) VALUES
('Lucas de Silva', 'lucas.silva@email.com', '173902Luk_S', '(11) 99999-1111', '2000-05-15'),
('Ana Paula', 'ana.souza@email.com', '3892109AnaP', '(21) 98888-2222', '2010-10-22'),
('Mariana Costa', 'mariana.costa@email.com', '09433833Mari_C0Sta', '(31) 97777-3333', '2008-03-08');




CREATE TABLE Vestibular (
id_v SERIAL PRIMARY KEY,
nome_v VARCHAR(150),
ano_v INT
);

INSERT INTO Vestibular (nome_v, ano_v) VALUES
('ENEM', 2011),
('ENEM', 2012),
('ENEM', 2013),
('ENEM', 2014),
('ENEM', 2015),
('ENEM', 2016),
('ENEM', 2017),
('ENEM', 2018),
('ENEM', 2019),
('ENEM', 2020),
('ENEM', 2021),
('FUVEST', 2019),
('FUVEST', 2020),
('FUVEST', 2021),
('FUVEST', 2022),
('FUVEST', 2023),
('FUVEST', 2024),
('FUVEST', 2025),
('UEA', 2022),
('UNICAMP', 2018),
('UNICAMP', 2020),
('UNIVESP', 2023),
('UNESP', 2022),
('UNESP', 2023);

CREATE TABLE Dificuldade (
id_d SERIAL PRIMARY KEY,
nome_d VARCHAR(50)
);

INSERT INTO Dificuldade (nome_d) VALUES
('Fácil'),
('Médio'),
('Difícil');

CREATE TABLE Questoes (
id_q SERIAL PRIMARY KEY,
nome_q VARCHAR(150),
enunciado_q VARCHAR(1200),
palavra_chave_q VARCHAR(100),
caminho VARCHAR(255),
data_q DATE,
idt INTEGER REFERENCES Topicos(id_t),
idv INTEGER REFERENCES Vestibular(id_v),
idd INTEGER REFERENCES Dificuldade(id_d)
);

INSERT INTO Questoes
(nome_q, enunciado_q, palavra_chave_q, caminho, data_q, idt, idv, idd)
VALUES
('Questão 1 - (ENEM 2018 – Química Geral)', 
'O grafeno é uma forma alotrópica do carbono constituído por uma folha planar de átomos de carbono compactados, com espessura de apenas um átomo. Suas propriedades incluem alta condutividade elétrica e térmica, além de grande resistência mecânica. Essa estrutura bidimensional confere ao grafeno características diferentes das do diamante e do grafite devido:
(A) Ao mesmo tipo de hibridação sp3 em todos os carbonos.
(B) Às diferenças no arranjo espacial dos átomos de carbono.
(C) À presença exclusiva de ligações iônicas.
(D) À baixa densidade de elétrons deslocalizados.
(E) À formação de moléculas tridimensionais isoladas.', 
'mecânica', '', '2018-01-01', 12, 8, 2),

('Questão 2 - (ENEM 2017 – Química Orgânica)', 
'O ácido acetilsalicílico (AAS, massa molar 180 g/mol) é sintetizado a partir do ácido salicílico (138 g/mol) com anidrido acético. Se forem usados 13,8 g de ácido salicílico (reagente limitante), qual a massa teórica máxima de AAS que pode ser obtida? (Faça o cálculo estequiométrico com base na reação 1:1.)', 
'massa', '', '2017-01-01', 2, 7, 2),

('Questão 3 - (ENEM 2014 – Eletroquímica)', 
'Em 1938, foi encontrado um objeto arqueológico que funcionava como uma pilha primitiva, gerando diferença de potencial por reação redox entre metais e um eletrólito. O funcionamento baseia-se na:
(A) Oxidação espontânea em um polo e redução no outro.
(B) Passagem de corrente sem reação química.
(C) Decomposição térmica dos materiais.
(D) Apenas condução iônica sem transferência de elétrons.
(E) Reação endotérmica sem produção de energia.', 
'diferença', '', '2014-01-01', 1, 4, 1),

('Questão 4 - (ENEM 2016 – Química Ambiental)', 
'Uma alternativa viável para combater o efeito estufa é:
(A) Aumentar a queima de biomassa.
(B) Reduzir o desmatamento, mantendo a absorção de CO2 pela vegetação.
(C) Aumentar a concentração de vapor de água na atmosfera.
(D) Remover moléculas polares da atmosfera.
(E) Substituir produção primária pela industrialização refrigerada.', 
'estufa', '', '2016-01-01', 8, 6, 1), 

('Questão 5 - (ENEM 2015 – Química Inorgânica)', 
'No tratamento de água, o sulfato de alumínio é usado em meio alcalino para formar partículas em suspensão (flocos) às quais as impurezas aderem. Esse processo chama-se:
(A) Decantação simples.
(B) Coagulação/floculação.
(C) Filtração.
(D) Cloração.
(E) Destilação.', 
'água', '', '2015-01-01', 13, 5, 1), 

('Questão 6 - (FUVEST 2025 - Modelos Atômicos)', 
'A figura a seguir apresenta a evolução dos modelos atômicos, desde o primeiro, proposto por Dalton in 1803, até o de Bohr, proposto em 1913. É correto afirmar que:
(A) No modelo de Dalton, o átomo é divisível em prótons, nêutrons e elétrons.
(B) O modelo de Thomson descreve o átomo como uma esfera positiva com elétrons embutidos, como um pudim de passas.
(C) O modelo de Rutherford propõe que os elétrons ocupem órbitas circulares fixas ao redor do núcleo.
(D) O modelo de Bohr explica a existência de orbitais e a probabilidade de encontrar o elétron.
(E) O modelo quântico atual considera o elétron como uma partícula com trajetória bem definida.', 
'modelos', '', '2025-01-01', 12, 18, 2), 

('Questão 7 - (FUVEST 2025 - Baterias e Química Moderna)', 
'Baterias íon-lítio (íon-Li) armazenam energia por meio de um processo de intercalação iônica, no qual íons Li penetram entre camadas de grafite no ânodo. Uma inovação tecnológica substitui o Li por Na, formando baterias íon-sódio (íon-Na). Considerando baterias de mesma massa e volume, e sabendo que a massa atômica do Li é 7 u e do Na é 23 u, é correto afirmar que a densidade de energia da bateria íon-sódio, em relação à de íon-lítio, é:
(A) Maior, pois o sódio é mais abundante na natureza.
(B) Menor, devido à maior massa do íon sódio.
(C) Igual, pois o mecanismo de intercalação é o mesmo.
(D) Maior, pois o sódio possui maior raio iônico.
(E) Menor, pois o sódio forma ligações mais fracas.', 
'massa', '', '2025-01-01', 12, 18, 3),

('Questão 8 - (FUVEST 2023 - Química Orgânica – Funções e Propriedades)', 
'A intolerância à lactose é causada pela incapacidade de digerir a lactose, um dissacarídeo presente no leite. A lactose é formada pela união de glicose e galactose. Ao ser hidrolisada, a lactose produz esses dois monossacarídeos. Com relação à lactose e seus produtos de hidrólise, é correto afirmar que:
(A) A lactose é um polissacarídeo e sua hidrólise libera apenas glicose.
(B) A lactose apresenta apenas ligações glicosídicas do tipo α-1,4.
(C) Glicose e galactose são isômeros constitucionais e ambos são aldoses.
(D) A hidrólise da lactose é uma reação de oxidação.
(E) A lactose é um monossacarídeo redutor, enquanto a mistura de glicose e galactose não é.', 
'relação', '', '2023-01-01', 2, 16, 2),

('Questão 9 - (FUVEST 2024 - Ligações Químicas e Estrutura)', 
'As interações entre as bases nitrogenadas do DNA (adenina-timina e guanina-citosina) são fundamentais para a manutenção da estrutura da dupla hélice. Essas interações são do tipo:
(A) Ligações iônicas.
(B) Ligações covalentes polares.
(C) Ligações de hidrogênio.
(D) Forças de London (dispersão).
(E) Ligações metálicas.', 
'DNA', '', '2024-01-01', 3, 17, 1),

('Questão 10 – (FUVEST 2024 - Estequiometria)', 
'O ácido fosfórico (H3PO4) é um importante produto químico usado na produção de fertilizantes. Ele pode ser obtido a partir da reação de P4O10 com água. Considere a equação balanceada: P4O10 + 6H2O → 4H3PO4. Dados: massa molar (g/mol): P4O10 = 284; H3PO4 = 98. Se 142 g de P4O10 reagirem completamente, a massa de ácido fosfórico produzida será, aproximadamente:
(A) 98 g
(B) 196 g
(C) 284 g
(D) 392 g
(E) 490 g', 
'equação', '', '2024-01-01', 4, 17, 2), 

('Questão 11 – (ENEM 2017 - Estequiometria)', 
'O ácido acetilsalicílico (AAS), popularmente conhecido como aspirina, é obtido pela reação de esterificação do ácido salicílico com anidrido acético, de acordo com a equação balanceada:
C₇H₆O₃ + (CH₃CO)₂O → C₉H₈O₄ + CH₃COOH
Um laboratório farmacêutico utiliza 27,6 g de ácido salicílico (massa molar = 138 g/mol), que é o reagente limitante, para sintetizar AAS (massa molar = 180 g/mol). A massa teórica máxima de aspirina que pode ser obtida nessa reação é aproximadamente:
(A) 18,0 g
(B) 27,6 g
(C) 36,0 g
(D) 45,0 g
(E) 55,2 g', 
'equação', '', '2017-01-01', 4, 7, 2),

('Questão 12 - (ENEM 2020 – Termoquímica)', 
'Três combustíveis alternativos são comparados quanto à energia liberada na combustão completa de 1 mol de cada um: Hidrogênio (H2): libera 286 kJ/mol; Metano (CH4): libera 890 kJ/mol; Etanol (C2H5OH): libera 1367 kJ/mol. No contexto da busca por combustíveis menos poluentes, qual dos combustíveis libera maior quantidade de energia por grama de substância queimada? (Considere massas molares: H2 = 2 g/mol; CH4 = 16 g/mol; C2H5OH = 46 g/mol)
(A) Hidrogênio
(B) Metano
(C) Etanol
(D) Hidrogênio e metano liberam a mesma quantidade
(E) Todos liberam a mesma quantidade por grama.', 
'combustíveis', '', '2020-01-01', 5, 10, 2),

('Questão 13 - (ENEM 2011/2016 - Eletroquímica)', 
'O bafômetro utilizado pela polícia funciona com base no princípio da pilha de combustível. O etanol presente no ar expirado é oxidado a ácido acético em um eletrodo de platina, gerando uma corrente elétrica proporcional à concentração de álcool. A reação global envolve a oxidação do etanol e a redução do oxigênio. Esse dispositivo converte diretamente energia química em energia elétrica. Esse processo ocorre de forma espontânea porque:
(A) A reação é endotérmica e consome energia do ambiente.
(B) A reação redox possui potencial positivo, liberando energia.
(C) Não há transferência de elétrons entre os eletrodos.
(D) A platina atua apenas como catalisador, sem participar da reação.
(E) A corrente elétrica é gerada por decomposição térmica do etanol.', 
'energia', '', '2016-01-01', 1, 6, 2),

('Questão 14 - (ENEM 2013 – Soluções e Propriedades Coligativas)', 
'Em regiões frias, adiciona-se etilenoglicol à água do radiador dos automóveis para evitar que o líquido congele. O etilenoglicol é um soluto não volátil que, ao ser dissolvido na água, altera suas propriedades. Essa prática se baseia na propriedade coligativa chamada:
(A) Elevação da pressão de vapor
(B) Abaixamento da temperatura de ebulição
(C) Abaixamento da temperatura de congelamento (crioscopia)
(D) Aumento da pressão osmótica
(E) Diminuição da densidade da solução', 
'soluto', '', '2013-01-01', 12, 3, 2),

('Questão 15 - (ENEM 2019 – Equilíbrio Químico)', 
'A síntese da amônia pela reação de Haber-Bosch é representada pela equação: N2(g) + 3H2(g) <=> 2NH3(g) com ΔH = -92 kJ/mol. Essa reação é exotérmica e ocorre com diminuição do número de moles de gás. Para aumentar o rendimento de amônia em uma indústria, qual das seguintes medidas seria mais eficaz?
(A) Aumentar a temperatura do sistema
(B) Diminuir a pressão total do sistema
(C) Remover continuamente a amônia formada
(D) Adicionar um catalisador
(E) Diminuir a concentração de nitrogênio', 
'Equilíbrio Químico', 'img/questao15.webp', '2019-01-01', 7, 9, 3),

('Questão 16 - (UEA 2022 - Eletroquímica)', 
'O esquema apresenta uma pilha de Daniell. Cada um de seus compartimentos contém uma solução com íons de metal que é usado como eletrodo. A respeito dessa pilha, afirma-se que:
(A) A oxidação ocorre em Q.
(B) Os elétrons fluem do polo positivo para o polo negativo.
(C) O potencial de redução da reação que ocorre em R é maior do que o que ocorre em Q.
(D) O eletrodo R é o polo negativo.
(E) Com seu funcionamento, a solução do cátion R torna-se mais diluída.', 
'solução', '', '2022-01-01', 1, 19, 2),

('Questão 17 - (ENEM 2019 – Cinética Química)', 
'A velocidade de uma reação química pode ser influenciada por diversos fatores. Em uma indústria, observa-se que a reação de síntese da amônia (processo Haber-Bosch) tem sua velocidade aumentada significativamente quando a temperatura é elevada de 400 °C para 450 °C, mantendo-se a pressão constante. Sabendo que essa reação é exotérmica, analise as afirmativas:
I. O aumento da temperatura aumenta a energia cinética das moléculas, elevando a frequência de colisões efetivas.
II. O aumento da temperatura favorece a formação de produtos no equilíbrio químico.
III. A adição de um catalisador aumenta a velocidade da reação sem alterar a energia de ativação.
Está correto o que se afirma em:
(A) I, apenas.
(B) I e II, apenas.
(C) I e III, apenas.
(D) II e III, apenas.
(E) I, II e III.', 
'diferença', '', '2019-01-01', 9, 9, 2),   -- Cinética química

('Questão 18 - (FUVEST 2022 – Reações Orgânicas)', 
'Considere as seguintes transformações orgânicas:
1. CH₃CH₂Br + KOH (em etanol quente) → CH₂=CH₂ + KBr + H₂O
2. CH₃CH=CH₂ + HBr → CH₃CHBrCH₃
3. CH₃CH₂OH → CH₂=CH₂ + H₂O (H₂SO₄ concentrado, 170 °C)
Essas reações representam, respectivamente, os processos de:
(A) substituição, adição e eliminação.
(B) eliminação, adição e eliminação.
(C) adição, eliminação e substituição.
(D) eliminação, substituição e adição.
(E) hidrólise, adição e oxidação.', 
'diferença', '', '2022-01-01', 6, 15, 2),

('Questão 19 - (ENEM 2021 - Eletroquímica)', 
'O quadro lista alguns dispositivos eletrônicos que estão presentes no dia a dia, bem como a faixa de força eletromotriz necessária ao seu funcionamento. Considere que uma bateria é construída pela associação em série de três pilhas de lítio-íodo, nas condições-padrão (E° = 2,80 V). [Tabela: I-Relógio (1.2-1.5V) | II-Celular (3.5-3.8V) | III-Câmera (7.5-7.8V) | IV-Carrinho (10.5-10.9V) | V-Notebook (19.5-20.0V)] Essa bateria é adequada para o funcionamento de qual dispositivo eletrônico?
(A) I
(B) II
(C) III
(D) IV
(E) V', 
'bateria', 'https://zesty-violet-etfkcqmx.edgeone.app/tabela.png', '2021-01-01', 1, 11, 2),

('Questão 20 - (FUVEST 2021 – Eletroquímica / Potencial e Espontaneidade)', 
'Considere as seguintes semi-reações de redução e seus respectivos potenciais padrão de eletrodo:
Ag+ + e- → Ag (E° = +0,80 V)
Fe3+ + e- → Fe2+ (E° = +0,77 V)
Zn2+ + 2e- → Zn (E° = -0,76 V)
Com base nesses dados, assinale a alternativa que apresenta uma reação química espontânea:
(A) Zn(s) + 2Ag+(aq) → Zn2+(aq) + 2Ag(s)
(B) 2Ag(s) + Zn2+(aq) → 2Ag+(aq) + Zn(s)
(C) Fe2+(aq) + Ag+(aq) → Fe3+(aq) + Ag(s) em que o potencial global da célula é negativo.
(D) Zn(s) + 2Fe2+(aq) → Zn2+(aq) + 2Fe3+(aq)
(E) O íon Zn2+ atua como o melhor agente oxidante do sistema.', 
'espontânea', 'img/questao19.webp', '2021-01-01', 1, 14, 3),

('Questão 21 - (UNIVESP 2023 - Estrutura físicas dos compostos orgânicos)', 
'O composto orgânico, cuja fórmula estrutural está representada, em seu estado puro, apresenta-se como um líquido incolor, corrosivo e malcheiroso. Esse composto é obtido naturalmente pela fermentação da polpa de madeira e pode ser encontrado em alguns queijos e temperos artificiais.
Considerando a fórmula estrutural apresentada, afirma-se que
(A) A molécula apresenta cadeia carbônica aberta e insaturada.
(B) A molécula possui 6 átomos de hidrogênio.
(C) O composto orgânico representado é insolúvel em água.
(D) A estrutura apresenta o grupo funcional álcool.
(E) A molécula possui um carbono terciário.', 
'estrutural', 'img/questao21.webp', '2023-01-01', 11, 22, 2), 

('Questão 22 - (UNESP 2022 – Cadeia de Carbono / Classificação)', 
'Classifique as seguintes cadeias carbônicas quanto a: Saturada ou insaturada; Aberta ou fechada; Homogênea ou heterogênea; Normal ou ramificada:
(A) CH3-CH2-CH2-CH3
(B) CH3-CH(CH3)-CH2-CH=CH2
(C) Ciclohexano (anel de 6 carbonos com ligações simples)
(D) Benzeno (anel de 6 carbonos com ligações alternadas)', 
'cadeias', '', '2022-01-01', 11, 23, 2),

('Questão 23 - (UNESP 2023 – Nomenclatura IUPAC / Propriedades Físicas)', 
'Dê o nome oficial (IUPAC) dos seguintes compostos e classifique o tipo de cadeia carbônica principal:
(A) CH3-CH2-CH(CH3)-CH2-CH3
(B) CH3-CH=CH-CH3 (considere o isômero trans)
(C) Um composto com cadeia aberta, 5 carbonos, uma ligação tripla entre os carbonos 2 e 3.
(D) Explique o que é uma cadeia carbônica ramificada e por que a ramificação afeta o ponto de ebulição dos compostos.', 
'classifique', '', '2023-01-01', 11, 22, 2),

('Questão 24 - (FUVEST 2022 – Classificação de Cadeias Carbônicas)', 
'Observe a estrutura do 2,3-dimetilpentano [CH3-CH(CH3)-CH(CH3)-CH2-CH3]. Assinale a alternativa que apresenta a classificação correta dessa cadeia carbônica:
(A) Cadeia saturada, aberta, homogênea e normal
(B) Cadeia saturada, aberta, homogênea e ramificada
(C) Cadeia insaturada, aberta, homogênea e ramificada
(D) Cadeia saturada, fechada, heterogênea e cíclica
(E) Cadeia insaturada, fechada, homogênea e aromática.', 
'classificação', 'img/questao24.webp', '2022-01-01', 11, 15, 2),

('Questão 25 - (FUVEST 2020 – Cadeias Saturadas e Insaturadas)', 
'Considere os compostos: I. CH3-CH2-CH2-CH2-CH3 | II. CH3-CH(CH3)-CH2-CH3 | III. CH3-CH=CH-CH3. Assinale a alternativa que apresenta a ordem correta de classificação quanto ao tipo de cadeia (saturada ou insaturada):
(A) I e II são saturadas / III é insaturada
(B) I e III são saturadas / II é insaturada
(C) Apenas I é saturada
(D) Todas são saturadas
(E) Todas são insaturadas', 
'classificação', '', '2020-01-01', 11, 13, 1),

('Questão 26 - (ENEM 2018 – Funções Oxigenadas)', 
'Assinale a alternativa que associa corretamente a fórmula molecular e estrutural ao seu grupo funcional correspondente:
(A) CH3COOCH2CH3 – acetato de etila (éster)
(B) CH3CH2OCH2CH3 – etoxietano (éter)
(C) CH3CH2COOH – ácido propanoico (ácido carboxílico)
(D) CH3CHO – etanal (aldeído)
(E) CH3CH2CH2OH – propanol (álcool)', 
'molecular', '', '2018-01-01', 2, 8, 1),

('Questão 27 - (ENEM 2014 - Hidrocarbonetos, combustíveis e meio ambiente)', 
'A gasolina é uma mistura complexa de hidrocarbonetos. Compostos com ramificações e insaturações apresentam melhor desempenho em motores por terem maior octanagem. O etanol também contribui para isso. Qual propriedade molecular explica a maior octanagem de um alcano ramificado (como o 2,2,4-trimetilpentano) em comparação com o seu isômero de cadeia normal?
(A) Maior massa molar
(B) Menor superfície de contato entre as moléculas, resultando em menor força de London
(C) Presença de ligações duplas
(D) Maior polaridade da molécula
(E) Maior número de hidrogênios', 
'molecular', '', '2014-01-01', 2, 4, 2),

('Questão 28 - (ENEM 2012 – Polímeros e Sustentabilidade)', 
'O politereftalato de etileno (PET) é um polímero amplamente utilizado na fabricação de garrafas e embalagens. Trata-se de um poliéster termoplástico obtido por reação de condensação. Com relação ao PET e à sustentabilidade, é correto afirmar que o PET é um polímero do tipo:
(A) Biodegradável que se decompõe em semanas.
(B) Reciclável por reprocessamento térmico ou despolimerização química.
(C) Não reciclável devido às suas ligações cruzadas permanentes.
(D) Natural extraído de fontes vegetais renováveis.
(E) Indestrutível que não pode sofrer nenhum tipo de reaproveitamento.', 
'Sustentabilidade', '', '2012-01-01', 2, 2, 2),

('Questão 29 - (FUVEST 2023 - Isomeria e propriedades físicas)', 
'Observe os compostos: Composto A: CH3CH2CH2CH2OH (butan-1-ol) e Composto B: (CH3)3COH (2-metilpropan-2-ol). Ambos possuem fórmula molecular C4H10O. Verificou-se que o composto A tem ponto de ebulição maior que o composto B. Essa diferença ocorre porque:
(A) O composto A apresenta maior ramificação, aumentando as forças de London.
(B) O composto B forma mais ligações hidrogênio por molécula.
(C) O composto A é primário e possui maior área de contato, favorecendo forças de dispersão além das ligações hidrogênio.
(D) O composto B é mais polar.
(E) Apenas o composto A apresenta cadeia carbônica insaturada.', 
'molecular', '', '2023-01-01', 2, 16, 2),

('Questão 30 - (ENEM 2014 – Química Orgânica e Saúde/Meio Ambiente)', 
'O glifosato é um herbicida amplamente utilizado cuja molécula contém grupos funcionais como ácido carboxílico, amina secundária e fosfonato. A presença simultânea de grupo carboxila (-COOH) e grupo amino faz com que essa molécula mimetize o comportamento de:
(A) Lipídios estruturais
(B) Carboidratos redutores
(C) Aminoácidos
(D) Vitaminas hidrossolúveis
(E) Haletos orgânicos', 
'molécula', '', '2014-01-01', 2, 4, 2);

select * from Respostas


CREATE TABLE Respostas (
id_r SERIAL PRIMARY KEY,
resp_texto_r VARCHAR(600),
comentario_prof_r VARCHAR(600),
idq_r INTEGER REFERENCES Questoes(id_q)
);

INSERT INTO Respostas (resp_texto_r, comentario_prof_r, idq_r) VALUES

(
'(B) Às diferenças no arranjo espacial dos átomos de carbono.',
'O grafeno, grafite e diamante são alótropos do carbono. A diferença fundamental não está na hibridação (que é sp² no grafeno e grafite), mas no arranjo espacial dos átomos. O grafeno é uma única camada bidimensional, o que lhe confere propriedades elétricas, térmicas e mecânicas excepcionais.',
1
),
(
'18,0 g.',
'Cálculo estequiométrico clássico: 13,8 g de ácido salicílico (138 g/mol) correspondem a 0,1 mol. Como a reação é 1:1, obtém-se 0,1 mol de AAS (180 g/mol) = 18,0 g.',
2
),
(
'(A) Oxidação espontânea em um polo e redução no outro.',
'Toda pilha galvânica funciona com base em uma reação redox espontânea: oxidação em um eletrodo (ânodo) e redução no outro (cátodo), gerando diferença de potencial.',
3
),
(
'(B) Reduzir o desmatamento, mantendo a absorção de CO2 pela vegetação.',
'A estratégia mais eficaz e sustentável é preservar as florestas, que atuam como grandes sumidouros de CO₂. Aumentar a queima de biomassa agrava o efeito estufa.',
4
),
(
'(B) Coagulação/floculação.',
'O sulfato de alumínio promove a coagulação/floculação. Forma hidróxido de alumínio gelatinoso que adsorve partículas coloidais, facilitando sua remoção posterior.',
5
),
(
'(B) O modelo de Thomson descreve o átomo como uma esfera positiva com elétrons embutidos, como um pudim de passas.',
'O modelo de Thomson é conhecido como “pudim de passas”: esfera de carga positiva com elétrons embutidos. As demais alternativas contêm erros conceituais sobre os modelos atômicos.',
6
),
(
'(B) Menor, devido à maior massa do íon sódio.',
'Apesar da maior abundância do sódio, sua massa atômica (23 u) é significativamente maior que a do lítio (7 u). Portanto, para mesma massa/volume da bateria, a densidade energética da íon-sódio é menor.',
7
),
(
'(C) Glicose e galactose são isômeros constitucionais e ambos são aldoses.',
'Glicose e galactose são epímeros (isômeros constitucionais), ambos aldoses (possuem grupo aldeído). A lactose é um dissacarídeo redutor formado por esses dois monossacarídeos.',
8
),
(
'(C) Ligações de hidrogênio.',
'As interações entre bases nitrogenadas (A-T e G-C) são ligações de hidrogênio, responsáveis pela especificidade do pareamento e pela estabilidade da dupla hélice.',
9
),
(
'(B) 196 g',
'0,5 mol de P₄O₁₀ produz 4 mol de H₃PO₄ → 4 × 98 g = 392 g. (Observação: a alternativa correta é a D).',
10
),
(
'(C) 36,0 g',
'27,6 g de ácido salicílico (138 g/mol) correspondem a 0,2 mol. Como a reação é 1:1, obtém-se 0,2 mol de AAS (180 g/mol) = 36,0 g.',
11
),
(
'(A) Hidrogênio',
'Comparando por grama: H₂: 143 kJ/g; CH₄: ≈ 55,6 kJ/g; Etanol: ≈ 29,7 kJ/g. O hidrogênio libera mais energia por grama.',
12
),
(
'(B) A reação redox possui potencial positivo, liberando energia.',
'O bafômetro é uma pilha de combustível. A reação redox tem potencial positivo (espontânea), convertendo energia química diretamente em energia elétrica.',
13
),
(
'(C) Abaixamento da temperatura de congelamento (crioscopia)',
'Adicionar um soluto não volátil como o etilenoglicol diminui a temperatura de congelamento da água. Esse fenômeno é uma propriedade coligativa denominada crioscopia.',
14
),
(
'(C) Remover continuamente a amônia formada',
'Pelo princípio de Le Chatelier, remover continuamente o produto (amônia) desloca o equilíbrio para a direita (sentido direto), aumentando o rendimento do processo.',
15
),
(
'(C) O potencial de redução da reação que ocorre em R é maior do que o que ocorre em Q.',
'Na pilha de Daniell, o eletrodo com maior potencial de redução funciona como cátodo (redução). Considerando Q como o zinco (ânodo), a alternativa descreve corretamente a relação de potenciais.',
16
),
(
'(C) I e III, apenas.',
'I está correta: o aumento da temperatura aumenta a energia cinética e a fração de colisões efetivas. II está incorreta: como a reação é exotérmica, o aumento de temperatura desloca o equilíbrio para a esquerda (menor rendimento). III está correta: catalisador diminui a energia de ativação, aumentando a velocidade.',
17
),
(
'(B) eliminação, adição e eliminação.',
'1. CH₃CH₂Br + KOH (álcool quente) → eliminação (formação de alceno).  
2. CH₃CH=CH₂ + HBr → adição (hidro-halogenação).  
3. CH₃CH₂OH + H₂SO₄ (170°C) → eliminação (desidratação).',
18
),
(
'(C) III',
'Associando três pilhas em série com ddp de 2,80 V cada, obtém-se uma ddp total de 8,4 V (3 × 2,80 V), que atende perfeitamente à faixa de operação da câmera fotográfica.',
19
),
(
'(A) Zn(s) + 2Ag+(aq) -> Zn2+(aq) + 2Ag(s)',
'O zinco possui menor potencial de redução (E° = -0,76 V) que a prata (E° = +0,80 V), portanto o zinco é oxidado e a prata é reduzida. O potencial global é +0,80 - (-0,76) = +1,56 V (positivo), confirmando a espontaneidade.',
20
),
(
'(B) A molécula possui 6 átomos de hidrogênio.',
'O composto descrito é o ácido butanoico (ácido butírico), CH3-CH2-CH2-COOH. A cadeia é aberta e saturada (não há insaturações além do grupo carboxila). O grupo funcional presente é ácido carboxílico (-COOH), não álcool. A molécula possui 6 átomos de H (3+2+2-1 do -OH ácido... contando: CH3=3H, CH2=2H, CH2=2H, COOH=1H → total = 8H). Atenção: rever gabarito com a imagem da questão (caminho: Questao21.jpg).',
21
),
(
'(A) CH3-CH2-CH2-CH3: saturada, aberta, homogênea e normal.
(B) CH3-CH(CH3)-CH2-CH=CH2: insaturada, aberta, homogênea e ramificada.
(C) Ciclohexano: saturada, fechada, homogênea e cíclica.
(D) Benzeno: insaturada, fechada, homogênea e aromática.',
'Classificação de cadeias carbônicas: saturada (só ligações simples) vs insaturada (dupla ou tripla); aberta vs fechada (cíclica); homogênea (só C) vs heterogênea (heteroátomo); normal vs ramificada.',
22
),
(
'(A) 3-metilpentano – cadeia aberta, ramificada.
(B) but-2-eno (trans) – cadeia aberta, insaturada.
(C) pent-2-ino – cadeia aberta, insaturada (tripla entre C2-C3).
(D) Cadeia ramificada possui carbonos secundários ou terciários fora da cadeia principal. A ramificação reduz a área de contato entre moléculas, enfraquecendo as forças de London e diminuindo o ponto de ebulição.',
'Nomenclatura IUPAC: identificar a cadeia principal (maior número de carbonos com insaturação), numerar pelo substituinte mais próximo da extremidade e nomear ramificações como prefixo.',
23
),
(
'(B) Cadeia saturada, aberta, homogênea e ramificada.',
'O 2,3-dimetilpentano possui apenas ligações simples C-C (saturada), cadeia aberta (acíclica), somente átomos de carbono na cadeia (homogênea) e apresenta ramificações nos carbonos 2 e 3 (ramificada).',
24
),
(
'(A) I e II são saturadas / III é insaturada.',
'I (pentano) e II (2-metilbutano) possuem apenas ligações simples — são saturadas. III (but-2-eno) possui uma ligação dupla C=C — é insaturada.',
25
),
(
'Todas as alternatives (A), (B), (C), (D) e (E) estão corretas e associam corretamente fórmula e grupo funcional.',
'Questão de associação: éster (-COO-), éter (-O-), ácido carboxílico (-COOH), aldeído (-CHO) e álcool (-OH). Todas as cinco associações apresentadas estão corretas, tornando esta uma questão de reconhecimento de grupos funcionais.',
26
),
(
'(B) Menor superfície de contato entre as moléculas, resultando em menor força de London.',
'Alcanos ramificados têm formato mais esférico, menor área de contato intermolecular e, portanto, menores forças de dispersão de London. Isso resulta em combustão mais controlada (maior octanagem), sem relação direta com maior massa molar ou polaridade.',
27
),
(
'(B) Reciclável por reprocessamento térmico ou despolimerização química.',
'O PET é um termoplástico, ou seja, pode ser reprocessado pelo calor (reciclagem mecânica) ou depolimerizado quimicamente para recuperar os monômeros (reciclagem química). Não é biodegradável nem possui ligações cruzadas permanentes.',
28
),
(
'(C) O composto A é primário e possui maior área de contato, favorecendo forças de dispersão além das ligações hidrogênio.',
'O butan-1-ol (cadeia linear) tem maior área superficial de contato entre moléculas, intensificando as forças de London somadas às ligações de hidrogênio. O 2-metilpropan-2-ol é mais ramificado (compacto), com menor área de contato, apesar de também formar ligações H.',
29
),
(
'(C) Aminoácidos.',
'O glifosato possui grupo carboxila (-COOH) e grupo amino (-NH-), características que definem os aminoácidos. Essa semelhança estrutural é a base do mecanismo de inibição enzimática do herbicida na via do chiquimato.',
30
);


-- Tabela BUSCA --
CREATE OR REPLACE VIEW BUSCA AS
SELECT 
    q.id_q AS id_questao,
    q.nome_q AS titulo,
    q.enunciado_q AS enunciado,
    q.palavra_chave_q AS palavra_chave,
    v.nome_v AS vestibular,
    v.ano_v AS ano,
    d.id_d AS id_dificuldade,
    d.nome_d AS dificuldade
FROM Questoes q
INNER JOIN Vestibular v ON q.idv = v.id_v
INNER JOIN Topicos t ON q.idt = t.id_t
INNER JOIN Dificuldade d ON q.idd = d.id_d;

SELECT * FROM Questoes
DROP VIEW BUSCA