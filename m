Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923662;
	b=p3erbEsvZEYNeYQjYDEBDn8eHffuo225BIh3omHgzY2VkG2P3okGBbpGQc6cXb2cFkgv
	 +Vx2RXoT4VyGKRRKGy/fiBEy0V3DLXijJCAwbsDozSKidjjwPV3JNGjGb+RlEfT5kCbkV
	 1BAurLgEnbY2hHLsAlxXuXdyRNKjwj/aEz8DSY33uzP+FGRQsim2pE3Itmc8ojqhIi8mW
	 wIkc+Ro3OdJdehB3CQl18iNVkTrBITiBgiyqTFiUxA9+Y4dL+bsfyTz7FkB0aQH1J6UkL
	 +49PooUlGhNF4OQDQCh46VS0nNY8Gdts5GnucNR2dI0h6bq379KDlXpxiIJFgxnFZ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UGIxhmPqXJqpjNvizzXRa2U6yVK8K8wURD/PU7GNJYk=;
	b=FU/2+cuyBx7Ml2eJkhkECFmfnDW3lnMrQpRR1MJDveejK6vfjpx9PbM4hpT21uOdh+NU
	 8wdHhDnfzNZNIN2gJdmI+CbzGxYjVz6xKn9WrJuwZGRv1tQpnucFvqPSa6xAOxg4HPBC6
	 Wd2lVuntYsHUx8i8W2hRM920fZa8OAYNId/nYmpHnGXkN/y3HmAd67AmgfglIQPn5vPkF
	 iqd1jqoL6Z7r4RRutaPxiRIBJaUHAAYKdOF9PTou11sUTB4z8pYdqtBMGSmqTFO67iPsQ
	 Foh13bLzLRoWpRAHuFLDn8lEy+uBJX8lp46InTXBHv8863Hysi/p0hqQAgAND7XGQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bP+yWAV4;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C489606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C489606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bP+yWAV4
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADYWXd3495317
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=UGIxhmPqXJqpjNvizzXRa2U6yVK8K8wURD/PU7GNJ
	Yk=; b=bP+yWAV4UBWrGUKeTRP4Hi5xGPh7iXwIiUPKu+Y/mrrT4mJ6OcKYMbACT
	az28KELWFSVHlziUWgZK3Gbyqlr0gLRM9YI1aHkwrJOFbjolBCUVyNXIPXa60Qyk
	5TtdYbhvvSBXHwykfEXv7tIZFI83ysrXgfPTe2XuXtF+35BXKfARbDX2gMZsKL7H
	4ZokaMvpwD3BqjrrJj0qUwoIjO5lkG+qyWWOSoGxsOWZOcnlwU8q8vEK2AgFyNvC
	rkd5YSk3u3vmIPtPDwhKCno2QbjwldHig9szsIB+9AtwkUQ8R4//9mpsT1BHNGmZ
	0uPUA3UXmltjCH/0SteHGilCQCl6A==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78upm32-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:40 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGDDn7656041
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:40 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84ra12-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:27:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAHRc6A6292244
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 17:27:38 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EAE075805A;
	Thu, 10 Dec 2026 17:27:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9DF3B5805C;
	Thu, 10 Dec 2026 17:27:36 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 17:27:36 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH v2 0/2] s390: Use static call trampolines unconditionally
Date: Thu, 10 Dec 2026 18:27:33 +0100
Message-ID: <20261210172735.355391-1-hca@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX4qnOwLMgJDA2
 ZAWHsSa8Qs0ueSKb5kIM3UFAsYQchQLjUUD0AUzeRgpIEcq+tE/X1xFNyzxWZUzggBlAkbOTvSS
 fpEuhOKN0WSYkGGe0N4qMt8/eJ97EhYPUEqNV4jgf1wO8GWNNB0VOQhyXIWoWOYmZ0lmonYM85O
 vAWsYyFneeCkpURf8qgTOXkfTkQB26otyCBRFAQv61IRDzQZUgaqySSsrxP0KJXAF/2rCgb6j6/
 hwyaYkXx0WnpQx5JO2383lh7s7D3N0XwPEkmZawoM8q2CZjHga3e0M6u0sluuQOwrMuFe0/cFQx
 jqAG00BY0VPRd/NBAkubqG0jUXqBzsJdx9BI2y7khmtLvsvL5ZIi95L6PCeGbrclvNi/pMxBONq
 CMPqRPJZVXWEqrT7tL3rjndSOF3YP/pZeuHrXOrQCyXsuF0fgWQEijWyVfjF0cA2xv+uWvDiX5y
 PZbdUHRjIs1jefL5xLQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1ae10c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=44WVxeqLPzVoPRLHwBoA:9
X-Proofpoint-GUID: _dMOXRxBc4ENsw5BD2LGRm22SMZKl8O8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX/ZgsVZ25U29r
 WwTXUQNjhSmqMn9BdgUz8osgvHEAHAi0E/RsQkA1948RhMubEP2Iu19xnmCcD6DgTLvMhCaVRHG
 H9s+QAnuft/MjegEzXJH3IOoLuQHwYM=
X-Proofpoint-ORIG-GUID: _dMOXRxBc4ENsw5BD2LGRm22SMZKl8O8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100067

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

Applies on top of linux-next 20261208.

Thanks,
Heiko

[1] https://lore.kernel.org/r/20261209164114.2978771-1-hca@linux.ibm.com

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
 arch/s390/kernel/static_call.c      | 31 +++++++---
 10 files changed, 181 insertions(+), 24 deletions(-)


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.53.0

