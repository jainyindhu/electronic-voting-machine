Electronic Voting Machine using Verilog

📌 Project Description

This project implements a simple Electronic Voting Machine (EVM) using Verilog HDL.

The system allows a voter to select one of four candidates by pressing a corresponding vote button. Each valid vote increments the selected candidate's vote count.

The design also includes a reset input to clear all vote counts.

🎯 Objectives

- Design a digital Electronic Voting Machine using Verilog HDL.
- Provide four candidate selection inputs.
- Count votes for each candidate.
- Prevent multiple candidates from receiving a vote at the same time.
- Display the vote count for each candidate.
- Verify the design using a Verilog testbench.

🧩 Candidate Configuration

Button| Candidate| Output Counter
"vote_A"| Candidate A| "count_A"
"vote_B"| Candidate B| "count_B"
"vote_C"| Candidate C| "count_C"
"vote_D"| Candidate D| "count_D"

🔌 Inputs

- "clk" – System clock
- "reset" – Clears all vote counts
- "vote_A" – Vote for Candidate A
- "vote_B" – Vote for Candidate B
- "vote_C" – Vote for Candidate C
- "vote_D" – Vote for Candidate D

🔌 Outputs

- "count_A" – Number of votes received by Candidate A
- "count_B" – Number of votes received by Candidate B
- "count_C" – Number of votes received by Candidate C
- "count_D" – Number of votes received by Candidate D
- "vote_valid" – Indicates that a valid vote has been registered

⚙️ Working Principle

1. The system is initially reset.
2. All candidate vote counters are set to zero.
3. A voter presses one candidate button.
4. On the active clock edge, the corresponding candidate counter is incremented.
5. "vote_valid" indicates that the vote was successfully registered.
6. If more than one candidate button is pressed simultaneously, the vote is considered invalid.
7. The process continues for each voter.

🛡️ Invalid Vote Condition

Only one candidate button should be active at a time.

For example:

vote_A = 1
vote_B = 0
vote_C = 0
vote_D = 0

This is a valid vote.

But:

vote_A = 1
vote_B = 1
vote_C = 0
vote_D = 0

is an invalid vote because multiple buttons are pressed simultaneously.

🛠️ Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- VS Code
- GitHub

▶️ Simulation

Compile the Verilog design and testbench:

iverilog -o evm_sim electronic_voting_machine.v electronic_voting_machine_tb.v

Run the simulation:

vvp evm_sim

The testbench also generates a waveform file:

electronic_voting_machine.vcd

Open it using GTKWave:

gtkwave electronic_voting_machine.vcd

📊 Example Test

The testbench performs the following voting sequence:

Candidate A → 2 votes
Candidate B → 3 votes
Candidate C → 1 vote
Candidate D → 2 votes
Invalid vote → 1 test

Expected final result:

Candidate A = 2
Candidate B = 3
Candidate C = 1
Candidate D = 2

🚀 Applications

- Educational FPGA projects
- Digital voting system demonstrations
- Verilog HDL learning
- RTL design practice
- Digital system design laboratories

⚠️ Note

This is an educational RTL simulation project and is not intended to represent a secure, certified real-world election system.

👩‍💻 Author

JAINY INDHU

Electronics and Communication Engineering