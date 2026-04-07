#import "template.typ": *

#set page(
  margin: (
    left: 7.5mm,
    right: 7.5mm,
    top: 8mm,
    bottom: 8mm
  ),
)

#set text(font: "Mulish")

#show: project.with(
  theme: rgb("#E7000B"),
  name: "Sagar",
  title: "Embedded Linux Developer",
  contact: (
    contact(
      text: "+91-8950-703322"
    ),
    contact(
      text: "sagarramdev173@gmail.com",
      link: "mailto:sagarramdev173@gmail.com"
    ),
    contact(
      text: "Panipat (Haryana)"
    ),
    contact(
      text: "github.com/sagarramdev173",
      link: "https://github.com/sagarramdev173"
    ),
    contact(
      text: "github.com/orasagar",
      link: "https://github.com/orasagar"
    )
  ),
  main: (
    section(
      title: "Summary",
      content: (
        subSection(
          content: [Linux Developer with 7+ years of experience in troubleshooting, bug resolution, and device driver development. Skilled in analyzing and swiftly resolving complex Linux ecosystem issues. Proficient in delivering quality product solutions and enhancing user experience through innovative Linux development. Seeking opportunities to contribute to stable and reliable software solutions.],
        ),
      ),
    ),
    section(
      title: "Experience",
      content: (
        subSection(
          title: "Oracle",
          titleEnd: "Bengaluru",
          subTitle: "Senior Member of Technical Staff",
          subTitleEnd: "(Oct 2023 - Present)",
          content: list(
            spacing: 0.50em,
            [Recognized as a *top 5 active contributor* to the PCP (Performance Co-Pilot) open source project.],
            [Developed a *DTrace* diagnostic tool to audit process signals and solve system hangs caused by RPM database transaction failures.],
            [Acted as key contact personnel for PCP project bugs and contributed enhancements.],
            [Actively collaborated with upstream community to contribute and align issue resolution efforts.],
            [Published Oracle Linux blogs on PCP tooling and diagnostics:
              #align(left)[
                #list(
                  spacing: 0.35em,
                  [https://blogs.oracle.com/linux/post/new-tools-for-performance-copilot],
                  [https://blogs.oracle.com/linux/post/how-to-write-a-data-viewing-tool-for-pcp],
                  [https://blogs.oracle.com/linux/oled-rpm-db-snooper],
                )
              ]
            ],
          ),
        ),
        subSection(
          title: "Oracle",
          titleEnd: "Bengaluru",
          subTitle: "Member of Technical Staff",
          subTitleEnd: "(May 2021 - Sep 2023)",
          content: list(
            spacing: 0.50em,
            [Responsible for troubleshooting and resolving bugs in Oracle Linux user space applications.],
            [Worked on trace-cmd, SELinux, and other critical Linux user-space tools.],
            [Used *Crash utility* for postmortem analysis of Linux VM core dumps.],
            [Used g-core and GDB to analyze user-space process states and resolve intermittent hangs/memory issues.],
            [Managed lifecycle of bug fixes for critical Linux subsystems.],
          ),
        ),
        subSection(
          title: "Carrier Corporation",
          titleEnd: "Hyderabad",
          subTitle: "Associate Software Engineer",
          subTitleEnd: "(Mar 2018 - Feb 2021)",
          content: list(
            spacing: 0.50em,
            [Worked in an agile Scrum environment on PIC6 controllers for commercial HVAC systems.],
            [Performed application-level debugging with GDB.],
            [Implemented and tested Modbus protocol at application level.],
            [Revamped alarm subsystem with dynamic detailed error information; reduced debugging time by 35% and downtime by 20%.],
            [Implemented tools: USB firmware upgrade, QR password generator, Excel to JSON utility in Python, JSON integration with C.],
            [Performed BeagleBone bootloader flashing over serial and Ethernet.],
          ),
        ),
      ),
    ),
    section(
      title: "Academic Details",
      content: (
        subSection(
          title: "CDAC-HYD",
          subTitle: "Post graduation diploma - Embedded system design",
          titleEnd: "(Aug 2017 - Feb 2018)",
          content: [Grade: 65%],
        ),
        subSection(
          title: "ITS Engineering College",
          subTitle: "Bachelor of Technology in Electronics & Communication Engineering",
          titleEnd: "(Aug 2013 - June 2017)",
          content: [Grade: 73.24%],
        ),
        subSection(
          title: "S D MODERN SR SEC SCHOOL",
          subTitle: "Senior Secondary school - Physics, Chemistry and Math",
          titleEnd: "(Apr 2012 - Mar 2013)",
          content: [Grade: 70.6%],
        ),
      ),
    ),
    section(
      title: "Academic Projects",
      content: (
        subSection(
          title: "Beagle bone with a minimal file system with Azure IOT connectivity",
          titleEnd: "(Oct 2019 - Feb 2020)",
          content: [Created a minimal file system with BusyBox and Buildroot, compiled Linux kernel and custom protocol modules, customized U-Boot image, and integrated Azure IoT SDK.],
        ),
        subSection(
          title: "Linux Boot Security",
          titleEnd: "(Aug 2017 - Dec 2017)",
          content: [Implemented kernel-level boot protection requiring recognition of a pre-approved USB stick; boot halts if unauthorized USB is detected.],
        ),
        subSection(
          title: "Automatic Traffic Sign Detection and Recognition System Using MATLAB",
          titleEnd: "(Dec 2016 - Apr 2017)",
          content: [Built an outdoor object detection project for driver support systems/autonomous vehicles to detect red objects for speed control and illegal maneuver warnings using MATLAB.],
        ),
      ),
    ),
    section(
      title: "Declaration",
      content: (
        subSection(
          content: [
            I hereby declare that the information above is true to the best of my knowledge and belief.
            #v(2.5em)
            *Date*: ................... #h(2.8em) *Signature*: ..................
          ],
        ),
      ),
    )
  ),
  sidebar: (
    section(
      title: "Technical Skills",
      content: (
        subSection(
          title: "Operating System",
          content: (
            "Beagle bone Linux",
            "FreeRtos",
            "Oracle Linux",
            "Basics of yocto distro Builder",
            "Basics of qemu emulation",
            "Basics of docker",
          ).join(", "),
        ),
        subSection(
          title: "Bug Tracking Tools",
          content: (
            "IBM Rational Clear Quest",
            "Bugdb",
            "Bugzilla",
            "Jira",
          ).join(", "),
        ),
        subSection(
          title: "Programming Languages",
          content: (
            "C",
            "C++",
            "STL",
            "(Beginner level) Python",
            "Data Structures & Algorithms",
            "Python",
            "Shell Scripting",
          ).join(", "),
        ),
        subSection(
          title: "Network Protocols",
          content: (
            "I2C",
            "SPI",
            "UART",
            "Modbus and MQTT",
          ).join(", "),
        ),
        subSection(
          title: "Hardware",
          content: (
            "Beagle Bone Black",
          ).join(", "),
        ),
        subSection(
          title: "Version control",
          content: (
            "SVN",
            "GIT",
          ).join(", "),
        ),
        subSection(
          title: "Linux & Kernel",
          content: (
            "eBPF/BPF",
            "drgn",
            "dtrace",
            "systemd",
            "RPM package management",
          ).join(", "),
        ),
      ),
    ),
    section(
      title: "Awards",
      content: (
        subSection(
          title: "Carrier",
          subTitle: "Stallion Award               (Oct 2019 - Feb 2020)",
          content: [Got Stallion award for contribution to the alarm management system in PIC6 chiller.],
        ),
        subSection(
          title: "Carrier",
          subTitle: "Titan Award                   (Jun 2018 - Feb 2019)",
          content: [Contributed significantly in decreasing UI/application issues for Pitbull Chiller software ported to PIC6 and demonstrated as first app on PIC6.],
        ),
      ),
    ),
    section(
      title: "Certifications",
      content: (
        subSection(
          subTitle: "SPOKEN TUTORIAL",
          subTitleEnd: "(Aug 2015)",
          content: "C++ CERTIFICATION",
        ),
      ),
    ),
    section(
      title: "Languages",
      content: list(
        spacing: 0.28em,
        [*English* — Professional proficiency],
        [*Hindi* — Native],
        [*Punjabi* — Conversational],
      ),
    ),
    section(
      title: "Declaration",
      content: [I hereby declare that the information provided is true and complete to the best of my knowledge.],
    ),
  ),
)
