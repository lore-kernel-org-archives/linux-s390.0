Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995009;
	b=qgLS48moO74JQ4pMC2XigyOOlyoOobJXLHRwEoXJ78KraWX2whSes/Wq7CoYIquYIkX/
	 dofRKaYt87wIUcElnNFdIszgfAE4/dgzeV6/KehVk+cDbGcj3z5Qox+OrdwVe4cfvJpBc
	 NCVp7TUd+7V5cF28VqVodSpx/8IyNW2s7G3wbnbzEkSBSVm0zDSxsVwlqwJQsMbe/dpdc
	 ITLiFlsTyIkI357K572RzWfIAA8fIcwIPokp8AxEI9FYJMFoW7py4XEsrOXPgYQVi5Dua
	 0Y1LsXLLaLxowhYL66rzNVbKGZ5tqKo35j8lJ60PwDhOj5ZYw9MHAmvFcP5x6IbkFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IcOAlAcTDg6yWVoFSnjjq72DMjLIQ0Ucq1bE3igTfZk=;
	b=RwFBMaaClpmVgLrKi/Qw95JjPJxCewqhc6lcJpynorUuFwsX0ckM8OYYcSIpc9dUHkH4
	 zYbj9PXSp6QA+xwBt/kE6NV2XxZqLCvrIeRjMgyvzXNoT4fSmFE6FxSe5kRkz9dY2nFEB
	 C8V3wDZtWGsAwtQQ2xZCrp1s4pS1rHX5qPHzkpe8YdlMp1ttBBt2ZRLfWMaaEeBGf3Dqw
	 u0iAvwBwUZjS/S4oN5Lc7pJKk16IIYn4vgAhfQh0ltKzSWpFcCkIJAtNqC/UGpGor2xlU
	 R2kQA1Al84py7zuCl/ohRlP6FbfBXO5fMk4Izsp/npGymFc26GjZipLXNsU62aQrkcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CRgWDdd0;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE2C606A31A
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CRgWDdd0
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90JcI3856680
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=IcOAlAcTDg6yWVoFSnjjq72DMjLIQ0Ucq1bE3igTf
	Zk=; b=CRgWDdd0Q2ls7G0tYKomvBgz4Dy+O6Q6oXFySgm5WB7AsyMWw+H8nFjVk
	Hz2APUns8imtR4H32YDHN/QE5Fef1xi1JKEjOBuU1nzb4zdAqeeYFNrBMUjDn8pv
	uvztD7I22IS9hXoVJYLaUMTmDXFaoWYmh3x7MCnXSmWiMtV4DJKmrRedCbEx5HHr
	8ZRLe8z8ishgS2lDytL24Ju3E2j/2daMZMAlvtg24QgD4h3k3M/V/DJt9TxlOZeB
	836+Rbl3KXvCrO2ygPIUIGg2rYT2CGEto93EzRpA6wJQwuH+4OosUD621J0U3Z0c
	CItuIfSeMsJaarDyP2FQGi3kvrhzw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy83uh9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:47 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nIVm3318956
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:46 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jg8vb1sp8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 13:16:46 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBDGjXk6881820
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 13:16:45 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A35BB5805D;
	Fri, 11 Dec 2026 13:16:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9C70F58059;
	Fri, 11 Dec 2026 13:16:44 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 13:16:44 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH v3 0/2] s390: Use static call trampolines unconditionally
Date: Fri, 11 Dec 2026 14:16:41 +0100
Message-ID: <20261211131643.108858-1-hca@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXwyZuikpMMIPU
 aQ6VoYXOdSAM+uw5yxbtkU1JmTvULkXT1vM2NltIojSRSqIrFegJ74lH2SHk6Iu5p2cqmWGn182
 tMPSFavi66G+S26cVCul1ZradeCPpewgEnFjXktQjBx2hJD2MpC93VRuahz5hAiU1d6KNnCruRb
 BP2e0ahiO1tSa0ZBnDXho76OiupS//8S4/75Dd+XIcDgrJSRlgaIxMc6XZRWYwSiQXqDLJeB/n0
 sBECeyz8uQ27LpS+V8MvyiUcfILlOdeQa0Shrv/XJWyc297jRrAknmfOr+rcVRnjHUDkHrTOhnS
 /T2MAs8JKy3RnmfQTvqwk45zFIyY7lGTg8hNi8Qvs3kLnzvZL33+3+1LdhVhVGP6FSjdBAmps8O
 NOQqr6P0QkapjFhq3ztozfZHyYdNarQcQbLVm0fGBVqx1SXXZWU6s+BgLdVgZCbR3N3ULVjP3mE
 oKFuY3eoq73uwjNkf+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXx0byispNwAt9
 bP01j60HOtAMf8OCjB5gXEKQ3xRRdWp/NdR6/E8ab+v64yfbJw61kmaK5N9pYErUP5d+LwgmK7R
 Po5hVUqkemZUXQSlJc8t13pQ8xuA2vM=
X-Proofpoint-GUID: Lz9ELhLxyLrJgNU_F73EBs_xmVFPl6-j
X-Proofpoint-ORIG-GUID: Lz9ELhLxyLrJgNU_F73EBs_xmVFPl6-j
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1bf7bf cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=44WVxeqLPzVoPRLHwBoA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

v2->v3:
Address Sashiko review feedback of previous version [2]:

- Call text_poke_sync() inside of text_mutex to address a potential race.

v1->v2:
Address Sashiko review feedback of previous version [1]:

- Drop the _ASM_NOKPROBE macro (v1 patch 1). Instead of adding one kprobe
  blacklist entry per trampoline, blacklist the whole .static_call.text
  section of the kernel and of modules via arch_within_kprobe_blacklist().

- Fix modules build with CONFIG_EXPOLINE=y and CONFIG_EXPOLINE_EXTERN=n,
  where __s390_indirect_jump_r1 is not available to modules: let the
  trampoline contain its own thunk in that case.

- Skip rewriting the literal / jg displacement if the target is
  unchanged, and call text_poke_sync() outside of text_mutex.

Not changed:

- Unconditionally enabling HAVE_STATIC_CALL adds some overhead to the
  XDP receive path, as reported by Sashiko. This is considered minor
  and will be handled separately.

- Furthermore Sashiko suggested to skip text_poke_sync() if only the
  literal is updated (no facility 85). This is not correct:
  serialization only affects the CPU which performs it. Other CPUs
  may keep using an already fetched value of the literal until they
  execute a serializing instruction themselves (z/Architecture
  Principles of Operation, Chapter 5, "CPU Serialization", Programming
  Note 3). Therefore keep the IPI in both cases.

v1:
Currently s390 only selects HAVE_STATIC_CALL if CFI is enabled.
Otherwise static calls are plain indirect calls, which with expolines
also means a thunk.

Use the static call trampolines unconditionally. On machines with the
sequential-instruction-fetching facility (facility 85) the leading nop
of each trampoline is patched at boot to a direct jg to the target.
A static call then consists of a direct call to the trampoline and a
direct jump to the target, instead of an indirect call. There is no
indirect branch left whose target can be mispredicted, and no expoline
thunk.

Without the facility the trampoline still branches indirectly via a
literal, which costs one additional direct branch compared to the
generic implementation.

Changing a static call target does not require stop_machine() in
either case: only the jg displacement or the literal is rewritten.

This affects about 3200 trampolines in a typical config, of which
roughly half are tracepoints, and the rest mostly LSM hooks.

Applies on top of linux-next 20261210.

Thanks,
Heiko

[1] https://lore.kernel.org/r/20261209164114.2978771-1-hca@linux.ibm.com
[2] https://lore.kernel.org/r/20261210172735.355391-1-hca@linux.ibm.com

Heiko Carstens (2):
  s390/alternative: Define ALT_INSTR_MAX_LEN
  s390: Use static call trampolines unconditionally

 arch/s390/Kconfig                   |  2 +-
 arch/s390/boot/alternative.c        | 16 ++++-
 arch/s390/include/asm/alternative.h | 11 +++-
 arch/s390/include/asm/module.h      |  4 ++
 arch/s390/include/asm/sections.h    |  1 +
 arch/s390/include/asm/static_call.h | 90 +++++++++++++++++++++++++++--
 arch/s390/kernel/alternative.c      | 22 +++++--
 arch/s390/kernel/kprobes.c          | 23 ++++++++
 arch/s390/kernel/module.c           |  5 ++
 arch/s390/kernel/static_call.c      | 30 +++++++---
 10 files changed, 180 insertions(+), 24 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0

