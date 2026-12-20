#set text(
  font: "Libertinus Serif",
  size: 10pt
)
#set page(
    margin: (
        top: 0.8in,
        left: 0.8in, 
        right: 0.8in,
        bottom: 0.8in
    )
)
#set par(
  justify: true,
  leading: 0.6em
)
#align(center)[
  = Personal Project
  #text(size: 13pt)[
    *Jane Street Protocol Emulator ASIC*
  ]\
  *Preliminary Design Document*\
  Authors: Andy Chiem\
  Date: December 20th, 2026
]

#show heading: it => {
  set text(
    font: "New Computer Modern Sans Math",
    weight: 500,
  )
  set block(below: 0.8em, above: 1em)
  it
}
#set heading(numbering: "1.1  ")
#show heading.where(level: 1): set text(size: 15pt)
#show heading.where(level: 2): set text(size: 14pt)
#show heading.where(level: 3): set text(size: 13pt)
#show heading.where(level: 4): set heading(numbering: none)
#show heading.where(level: 4): set text(size: 11.8pt)

= Summary
Hi! My name is Andy. I'm a student at Cornell, and I'm attempting the protocol emulator ASIC challenge
posed by Jane Street. My rough initial idea for architecture came from an event and conversation with 
Etched co-founder Chris Zhu.

The issue of *reconfigurability and flexibility in ASICs* is something I encountered on Cornell
Blockchain, where I explored their use in zero-knowledge proofing (ZKP), and Jane Street's design problem 
offered a perfect opportunity to apply a simplistic, hardened block architecture along with a minimal sequencer 
(something of a mini CPU) to create a flexible, yet highly performant protocol emulator.

The theme itself also resonated with me, since I designed a 100G Ethernet emulator in software during 
my first internship. I recall wondering what it would look like to do something that complex in hardware.

// Additional credits to:
// Jack Frye? Andrew Myers? C2S2? 

= Objectives and Scope
Given time constraints (I'm beginning this right after finals week at Cornell wrapped up, giving me a 4-week timeline), 
I want to remain realistic while maintaining the rigor of ASIC verification (to the best of one very tired student's abilities)
and getting to tackle some interesting design and design verification problems.

*Key objectives:*\
- *Obviously, meet the specification.* UART, I2C, and SPI, making the most of an 8x4 tile area, with the flexibility to support new protocols after fabrication.
- *A cool FPGA emulation demo!* I have a personal Zybo Z7-SoC that I've used for a few personal projects, and getting my design working on an FPGA would not only improve my confidence in functionality, but also just be a cool thing to look at.
- *Rigorous, hands-on verification.* As was mentioned on the competition post, AI-assisted chip design is an incredible tool, and it makes verification even more of a crux of modern chip design. Some methods I want to work with are UVM, formal, constrained-random, and FPGA emulation.
- *An Ethernet extension?* Given my experience working on a high-speed Ethernet protocol emulator is one of the reasons I'm taking this on, I'm really interested in laying the groundwork for my chip to emulate Ethernet.

= Architecture
The rough idea is to make a number of hardened, highly efficient blocks for performing
tasks common to several communication protocols, like line coding, clock generation,
polynomial scrambling, and checksums, and then combine them with a small sequencer to
improve flexibility and allow for extension to more protocols.

*Simplicity* in design will be a major priority, for several reasons. Simple modules are
1. easier to verify, a key aspect of modern AI-assisted chip design
2. easier to reason about, so design doesn't stall and hopefully my release will be easily extensible
3. smaller in area, meaning we can fit more functionality onto the chip


== Sequencer
This section will define a rough idea of a sequencer for my purposes and establish a contract
for communication between my sequencer and blocks.

The goal of a sequencer here is to support protocol logic programs. As an in-between between
pure block configuration and a CPU, the goal is that I'll need a much less robust and therefore
much smaller 'processor', while maintaining flexibility e.g. someone could write a bit of code
and add a new protocol to the chip.

=== Control

=== Data

=== Events

=== Timing

=== Chaining

== Shifter

== CRC/LFSR

== Line coder

== Timer/divider

== Clock recovery

== Pin unit




