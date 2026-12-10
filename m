Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917639;
	b=omDdzX60Q1BbsTTnwhb0Gj+XdpaJ3XU0eW1JN34lND1yFhVXYiRFZaDyER3uocR3nGNN
	 EhR3sbKwX+WFV43fU+eU5Ch1CXApNb3hOX2Ez3bkp2sRXoxbnVsk9Nmjp/0gzRux3zyLQ
	 K2quIkK9TT3muqLMIqfGW/QUQg3mMZo5lLJbaffFc0rSa8rMrHOtua7nWxb+JMI++8eDI
	 P4sfkR+Ugk8BmyTEX2REnfYvvrcvwIsmym2RI/+Nk9wR7LeyG9q6ui/0puNSUqzhl7IPM
	 QZj97ySYQSQb/rjdgzkpdh3/tk7Duimztbora8nghHKg7CcwSZMHikm8+l8nffQQDhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZCX+MBZpKaa5BihEkdGFgVt7BhsAERGwOjopzpyorig=;
	b=SuN0htB0cRT0weInmgHfxRJ5SpDnao50//ahHZHGDydMo/W1tP49jPoI3plVR4DaMUOb
	 drSvPs8pW8hGiAo25oHo/ElKNASIcBH+wrsOMTinKw4sGwc8cuCUTELUUZgglzLrc/eqe
	 Fueb99c4fwpeXlsdzzWk8WV1fZqglFnKxCLYQO3CLWeo2zlJ4kw3AbQ8uEGyNgyXccv3a
	 yosimEYTXJTKhpKUCW3YgNY2t4QZQiGsUr0baWyF+N2gMxRP3EQ+WCMiPwXdRcPHzfcCG
	 01zwV2Ui14Az/N8mrYGBLYj4LAbOMmlByVRvXrCQxAZdM3+q2TI8SRgnTwSLd0I9zkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Loh5gbru;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F31660A262C;
	Thu, 10 Dec 2026 15:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F31660A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Loh5gbru
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7ARFA2474786;
	Thu, 10 Dec 2026 15:47:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=ZCX+MBZpKaa5BihEkdGFgVt7BhsAERGwOjopzpyor
	ig=; b=Loh5gbruSHt0nSG4wqLrf4ZN420cur6ToN89WhUn0ffcoLYtR4XJowH7A
	4FznpSnmaKTKUXm3sJL0/Aqfmz79uWoNZFUSxLvKVLcbCSHclBBcTJaLonAH+OnB
	cykZGVXlRCPaEtyOdxAFhApDKM2VW5FOqsTi89zlLgGhngSjKr/nQV8zzlnsDf/q
	elBBJf/RQbbsOZhhJRBfLOpeATY8Q30CQ6Xy3qEHjdmILdIJrG/nAkTFv8v0fnEM
	89vIGtqWUWPdiVbMueAywTY8gAg2c383ssZHehT+hmiW4i+3JkQ7rLRObKF2ggkE
	on6nL5YlW3dzJVGtQqSdHBpNzBEvg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r20c9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 15:47:09 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC9ReU3523662;
	Thu, 10 Dec 2026 15:47:08 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxutgvh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 15:47:08 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAFl7WG8717162
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 15:47:07 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 65C9A58054;
	Thu, 10 Dec 2026 15:47:07 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7525B58056;
	Thu, 10 Dec 2026 15:47:03 +0000 (GMT)
Received: from b35lp69.lnxne.boe (unknown [9.87.84.240])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 15:47:03 +0000 (GMT)
From: Christian Borntraeger <borntraeger@linux.ibm.com>
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: KVM <kvm@vger.kernel.org>, Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christoph Schlameuss <schlameuss@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>, Nico Boehr <nrb@linux.ibm.com>,
        Yvan Janssens <yvanj@cyber.gent>, Yi Lu <amatri@whu.edu.cn>,
        Jens Remus <jremus@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Oliver Upton <oupton@kernel.org>
Subject: [GIT PULL] KVM: s390: Features and fixes for 7.5
Date: Thu, 10 Dec 2026 16:47:02 +0100
Message-ID: <20261210154702.50581-1-borntraeger@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: X4t62-RkP-Qel3NHFraLCEzNOCHlCPG0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX0z879ELu2xZ/
 pJbB4/QdKk8y8LBFB0VX3Yit1Ftxv4heSnmrWEnEASGlaKICv03U4HnXFWVEnWnkPYtCgeWDH8m
 reMeHhKLtycWA8nv4O+vuvW15SUw8LDkmvMFEDYlgNTTncpFiPvSsUxLrO2BA9KfJlB2OhrJS3a
 P6eD66Z/Bg6cN2CEpGMbiVEOejj4W2/QKeaYjO4ZA1Jlob5MRdJDo/M359R1dYpWLikrH9qHv9f
 yM4A839bTUpSr4xxIUgL19vdRXd7xCivxWpULEqB/hPxs+qLWsskmj5+qc3ARe70ZzuOYDWGs3I
 r2UIfNoxnq/c0KZ3bqsf/e+h9/JDcO+bbnCPyfqGNmCZMQ8iLcfzZj2uuye3l/xI0AVUWTvKDNa
 6NXpx6sDjYP3Qd1Vu0WaRYgowG2oVNQxgMaSynvVefSzZs/aZB+tV7R53IfuxPIfQ5zERCVuzFA
 jo8PWa+LNDFXka7R0LQ==
X-Proofpoint-ORIG-GUID: X4t62-RkP-Qel3NHFraLCEzNOCHlCPG0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX4NSfsoh0bG5Y
 UQ5bEyLbO6JySpdiE5BoUUTEMkhvE9HLNd8CwEpFBnWoTeofNkLJiEwaNiY1plOGXEHHPm4K4PA
 KNqekxAnAbBn6TK//pF77FeEi9eIUWw=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1ac97d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=bp3cmTCO3tjxKg4zh8IA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

Paolo,

please pull the following changes for next (7.5). The branch is based on
Linux 7.4-rc5. It contains Oliver's topic branch kvm-arm64/sysregs-s390
(merged unmodified), which is why there are some arm64 changes in the
diffstat. These come via the kvmarm tree as well, so git will dedup
them.

There is no conflict with current master from my side.

Further s390 fixes for 7.4 are not part of this pull request. They go
via the kvm-s390-master tags.

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git  tags/kvm-s390-next-7.5-1

for you to fetch changes up to ef4fdfd1713fe14064e974d45737c83aa218d93d:

  KVM: s390: Fix stale comments (2026-12-10 14:57:02 +0100)

----------------------------------------------------------------
KVM: s390: Features and fixes for 7.5

- some selftests for fixes that went into 7.4-rc
	- vsie ESA mode
	- ESSA migration PGM_ADDRESSING
	- vsie validity

- arm on s390 system registers
	- arm parts via topic branch 'kvm-arm64/sysregs-s390'
	- remaining s390 parts

- arm on s390 host interrupt handling
- arm on s390 feature handling
- enable hpage by default
- Fixes

- s390 changes outside of KVM, routed via kvms390 as agreed with the s390 maintainers
	- machine check handling for guests
	- host interrupt handling for SAE
	- perf for guests

----------------------------------------------------------------
Andreas Grapentin (2):
      KVM: s390: arm64: Stub kvm_vgic_put/load to prepare for kvm_vcpu_wfi
      s390/perf: Recognize SAE guests

Christian Borntraeger (4):
      Merge branch 'kvm-arm64/sysregs-s390' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/oupton/linux into kvms390/next
      KVM: s390: selftests: vsie_esa_test: add r0 to clobber list
      s390/nmi: Do not forward service-processor damage to guests
      s390/perf: Do not dereference cpum_sf sample register

Claudio Imbrenda (2):
      KVM: s390: Enable 1M pages by default
      KVM: s390: Fix stale comments

Friedrich Welter (1):
      KVM: s390: arm64: Implement SVE for arm guests

Gautam Gala (4):
      KVM: s390: selftests: Add ESSA migration mode PGM_ADDRESSING regression test
      KVM: s390: pv: Remove misleading gaddr output from KVM_PV_DUMP_CONFIG_STOR_STATE
      KVM: s390: make kvm_s390_vm_stop_migration() void
      KVM: s390: selftests: Add vsie validity interception tests

Jens Remus (1):
      s390: Add range check asm macro

Steffen Eiden (31):
      s390: Guard emitting assembler macros for insn-common-asm.h
      KVM: arm64: Route VM ID register accesses through helpers
      KVM: arm64: Refactor idreg caching into dedicated structure
      KVM: arm64: Extract number of sys_reg_desc into a constant
      arm64: sysreg: Convert OSLSR to automatic register generation
      arm64: vdso: Define ARM64_S390_COMMON=1 for all vdso builds
      arm64: Prepare headers for sysreg sharing with s390
      arm64: Share system register related headers and functions with s390
      KVM: s390: arm64: Prepare for sharing arm64 SVE and ftr-reg code
      KVM: arm64: Prepare sys_regs.c for sharing with s390
      KVM: arm64: Share system register code with s390
      s390: tools: Share arm64/kvm headers
      s390: Read/write ARM system registers
      s390: Query arm guest time
      KVM: s390: arm64: Query Available Arm features
      KVM: s390: arm64: Verify machine feature set before loading
      KVM: s390: arm64: Implement feature sanitisation
      KVM: s390: arm64: Implement arm system register managing infrastructure
      KVM: s390: arm64: Integrate system registers into the host
      KVM: s390: arm64: Use QAAF init save area
      KVM: s390: arm64: Implement exception injection
      KVM: s390: arm64: Finalize page fault handling
      KVM: s390: arm64: Promote PTRAUTH capability
      s390: Report AEF features to sysfs
      s390/sae: Prepare handling host interrupts during SAE execution
      s390/sae: Add sae_entry and sae_exit symbols
      KVM: s390: Share mcck_volatile_info between KVMs
      s390: Rename CIF_MCCK_GUEST to CIF_MCCK_SIE
      s390/nmi: Handle MCCKs for SAE guests
      KVM: s390: arm64: Enable SError injection
      KVM: s390: arm64: Enable mcck forwarding

Sven Schnelle (2):
      s390/irq: Add kvm_exit callback for arm-on-s390
      KVM: s390: arm64: Enable host irq

Yi Lu (1):
      s390/vfio-ccw: Fix NULL workqueue destroy on init failure

Yvan Janssens (1):
      KVM: s390: selftests: Add a test for nested guests in ESA mode

 Documentation/ABI/testing/sysfs-firmware-aef       |  51 ++
 arch/arm64/include/asm/cache.h                     |   3 +
 arch/arm64/include/asm/cputype.h                   |   3 +
 arch/arm64/include/asm/kvm_emulate.h               |   5 +-
 arch/arm64/include/asm/kvm_host.h                  | 101 ++-
 arch/arm64/include/asm/spectre.h                   |  13 +-
 arch/arm64/include/asm/sysreg.h                    |  12 +-
 arch/arm64/kernel/vdso32/Makefile                  |   2 +
 arch/arm64/kvm/arm.c                               |   3 +
 arch/arm64/kvm/config.c                            |  12 +-
 arch/arm64/kvm/guest.c                             |  11 +-
 arch/arm64/kvm/hyp/nvhe/pkvm.c                     |  10 +-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c                 |   5 +-
 arch/arm64/kvm/sys_regs.c                          | 113 +--
 arch/arm64/kvm/sys_regs.h                          |   1 +
 arch/arm64/tools/sysreg                            |  14 +
 arch/s390/include/arm64/kvm_emulate.h              |   2 +
 arch/s390/include/arm64/kvm_hyp.h                  |  18 +
 arch/s390/include/arm64/kvm_nested.h               |   5 +
 arch/s390/include/arm64/sys_regs.h                 |   9 +
 arch/s390/include/asm/aef.h                        |  12 +
 arch/s390/include/asm/fpu-insn.h                   |   2 +-
 arch/s390/include/asm/insn-common-asm-emit.h       |   8 +
 arch/s390/include/asm/insn-common-asm.h            |  28 +
 arch/s390/include/asm/irq.h                        |   2 +
 arch/s390/include/asm/kvm_host.h                   |   3 +
 arch/s390/include/asm/kvm_host_arm64.h             | 240 +++++-
 arch/s390/include/asm/kvm_host_arm64_types.h       | 115 +++
 arch/s390/include/asm/kvm_host_s390.h              |   2 -
 arch/s390/include/asm/kvm_host_s390_types.h        |  14 -
 arch/s390/include/asm/kvm_host_types.h             |  14 +
 arch/s390/include/asm/nmi.h                        |  15 +-
 arch/s390/include/asm/processor.h                  |   6 +-
 arch/s390/include/asm/ptrace.h                     |   3 +
 arch/s390/include/asm/sae-asm.h                    |  45 ++
 arch/s390/include/asm/sae.h                        |  95 ++-
 arch/s390/include/asm/stacktrace.h                 |   3 +
 arch/s390/include/asm/thread_info.h                |   8 +-
 arch/s390/include/asm/timex.h                      |  53 ++
 arch/s390/kernel/Makefile                          |   2 +-
 arch/s390/kernel/aef.c                             | 192 +++++
 arch/s390/kernel/asm-offsets.c                     |   6 +-
 arch/s390/kernel/dis.c                             |   1 +
 arch/s390/kernel/entry.S                           |  68 +-
 arch/s390/kernel/irq.c                             |   9 +
 arch/s390/kernel/nmi.c                             |  64 +-
 arch/s390/kernel/perf_event.c                      |  82 ++-
 arch/s390/kvm/arm64/Makefile                       |   7 +-
 arch/s390/kvm/arm64/Makefile.gen                   |   3 +-
 arch/s390/kvm/arm64/arm.c                          | 201 +++++-
 arch/s390/kvm/arm64/arm.h                          |  14 +-
 arch/s390/kvm/arm64/exception.c                    | 109 +++
 arch/s390/kvm/arm64/feature.c                      | 178 +++++
 arch/s390/kvm/arm64/feature.h                      |  97 +++
 arch/s390/kvm/arm64/guest.c                        | 268 ++++++-
 arch/s390/kvm/arm64/handle_exit.c                  |   1 +
 arch/s390/kvm/arm64/inject_fault.c                 |  80 +-
 arch/s390/kvm/arm64/mmu.c                          |  74 +-
 arch/s390/kvm/arm64/qaaf.c                         |  85 +++
 arch/s390/kvm/arm64/qaaf.h                         |  12 +
 arch/s390/kvm/arm64/reset.c                        |  75 ++
 arch/s390/kvm/arm64/spectre.c                      |  51 ++
 arch/s390/kvm/arm64/sys_regs.c                     | 804 +++++++++++++++++++++
 arch/s390/kvm/arm64/trace.h                        |  50 ++
 arch/s390/kvm/gmap/dat.c                           |   2 +-
 arch/s390/kvm/gmap/kvm_mmu.c                       |   3 +-
 arch/s390/kvm/s390/pv.c                            |  16 +-
 arch/s390/kvm/s390/s390.c                          |  21 +-
 arch/s390/kvm/s390/s390.h                          |   4 +-
 arch/s390/tools/Makefile.arm64h                    |  11 +-
 arch/s390/tools/opcodes.txt                        |   3 +
 drivers/s390/cio/vfio_ccw_drv.c                    |   3 +-
 include/kvm/arm_arch_timer.h                       |   3 +
 tools/arch/arm64/include/asm/sysreg.h              |  12 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   2 +
 .../testing/selftests/kvm/include/s390/processor.h |   7 +
 tools/testing/selftests/kvm/s390/cmma_test.c       |  69 ++
 tools/testing/selftests/kvm/s390/vsie_esa_test.c   | 180 +++++
 .../selftests/kvm/s390/vsie_validity_test.c        | 435 +++++++++++
 79 files changed, 4094 insertions(+), 271 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-firmware-aef
 create mode 100644 arch/s390/include/arm64/kvm_hyp.h
 create mode 100644 arch/s390/include/arm64/sys_regs.h
 create mode 100644 arch/s390/include/asm/aef.h
 create mode 100644 arch/s390/include/asm/insn-common-asm-emit.h
 create mode 100644 arch/s390/include/asm/sae-asm.h
 create mode 100644 arch/s390/kernel/aef.c
 create mode 100644 arch/s390/kvm/arm64/exception.c
 create mode 100644 arch/s390/kvm/arm64/feature.c
 create mode 100644 arch/s390/kvm/arm64/feature.h
 create mode 100644 arch/s390/kvm/arm64/qaaf.c
 create mode 100644 arch/s390/kvm/arm64/qaaf.h
 create mode 100644 arch/s390/kvm/arm64/spectre.c
 create mode 100644 arch/s390/kvm/arm64/sys_regs.c
 create mode 100644 tools/testing/selftests/kvm/s390/vsie_esa_test.c
 create mode 100644 tools/testing/selftests/kvm/s390/vsie_validity_test.c
