Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834479;
	b=j3RlTRHdfZ4z3S6kVLFHbngdhPRp3w6V6uUkGyJmG0g/ygQAgvk/7N8hoIVfHAVlChKF
	 bFIbp2vgm6RDKZ/CIDcPgw5p2piqqYqrYAoxqGy86kKvMXHzS1kv/rs5Bd2dfVjbqs76N
	 uYMzaa1mH2ogo1vdvxfsqTTLhNVpImfMZHYAiV/klhUhWXlb/7xkqjqwmwB9jREtYF90c
	 a9TVj2TVFmAyeXdDnNX/U8U1NaTKwhOTHz6SYvpzt220hKTwqF4cOn1NF7R3WMU9r8ce4
	 DWzAQPvzbFCRK/CzlbuQfujQgncMVDb3byx/nrSEE6rW/fewu3Z1T76wsNCcv/fx4/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KE7dtt3QBXywfTuMFXIO5T6vJ+Ed2mVKcmbD5WQZJdE=;
	b=IlrCixhlMLHayW8COce1HDVCGRY9CUwmBcHnl+UtyS4Z43T47NHwUGYH5pCCNiMh/dx5
	 Vw4SWpxBUPcc7tNO8akkUhRWeNxfhlAFAB6J6zN2jypY5u1ghNeJNr5GblCiP8TiwCfgG
	 WqUCs6g12Zg45rFvFkrTSZQ4RPj0IuyhjSHKz2dTb6Z3Ssxcw7teUqAB/zeiqdJNo1OIw
	 1g00qRuUQ8O3y0o90UjjXKExOpDmlSS0DvbDEYVC7BCd4cnCKi6WpbRnQCisM3RK6C0fT
	 eU+cfuoNSsJ81q3A27TROYv7FFTgycuT9lWuYQSdIM1gkk4lQZLIlOyO5FeTFPtq4Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Mjg3RS1O;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F92B606A692
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 16:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F92B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Mjg3RS1O
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUXDN3495326
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 16:41:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=KE7dtt3QBXywfTuMFXIO5T6vJ+Ed2mVKcmbD5WQZJ
	dE=; b=Mjg3RS1OoO79qUjhS+pNa87fraLl92UyRgd31wI7h3MrK7tf76ToYJTVd
	G7gIYDxoI2634FlJH5kah6JrbQMKPRh8X+1hXSBGF65uj+5MInVnqoZgRoDfsppP
	v88I7rNDnbmbK6JpYnJmckc4WNReH9JCzvgkSfNv0KGMX/5hcNOQqtaZyu4Ff5PQ
	0cq/MpeKUzSrkDLMV3V2n+n1hU47LvS7/019V+xWLnhd0g3SqFL9qv5mHQRS7mDj
	x0wIlBXTGTze4O/Lu9ZLlR5DNJFgVIksJlEYhf/nHfZ7Lm7iL06qf8G9NIA/Nnih
	668sOt8F8uiAKYbK+1A9G2LkB3ZUg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qh6mc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:41:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GUvT81674486
	for <linux-s390@vger.kernel.org>; Wed, 9 Dec 2026 16:41:17 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjnqh3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:41:17 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9GfGlh23462654
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 16:41:16 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5103E58066;
	Wed,  9 Dec 2026 16:41:16 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 381F85805F;
	Wed,  9 Dec 2026 16:41:15 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 16:41:15 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Ilya Leoshkevich <iii@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-s390@vger.kernel.org
Subject: [PATCH 0/3] s390: Use static call trampolines unconditionally
Date: Wed,  9 Dec 2026 17:41:11 +0100
Message-ID: <20261209164114.2978771-1-hca@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: W5srdLyEWY2IyeppJh8CvVbjG-NFjBNr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX3HQAe+rnapTO
 8PCZoBhHUhQBk6O4BnTs7+uhd/9qxSOoCex2KP+IZFs2pVrx1Tov62gSdXi8sHEDGRQ7S9lfuHc
 ZZSa4XCnabyjPzf4NueniQ7soXKYccClG3SVbHQ7UYJMnFhtDnLcJrh8oNQaNyGc8JVK4syXzbW
 Bm5I1k/p/bfH1dCIbGwkIe26GMhJ2atn25mhQok5h1AXH1HSgAZbb0cyom8rhWEjdWt8jPa3LDu
 D+HdaUyqZSdgLuXFdCk4nf0iBtdvXO9mRRjOWsaKTBOiPonIqG0daaWcsYuvcUO5Ph3Gxtb6/mD
 Oxyw/5GqkoVWiqhzDcRYp88QaOVY4ZrCXz1Rq74qg84BKEhamoHV7it5xOxgSNJ4ljSPVNQiMFo
 vZSSqOR1Q8BTcwD9s6SJGUqkikBXW9gBSZYlUzOmhjgqWi/MvXTe/T1W7nqzqgxCk3b1HsY3qvl
 y345+vj3HI8hnN5fJ1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX47m0sAzjs/wh
 LE2/ZTt0NJTCaYU1J9/iPxMwZKPbKmawPnoUR5DWU0UlmqKCdH+aEBFUpq16fJb028nivTfXBYO
 Wz00ViiAXsC0UJj1dYb8kpHB0fwXju4=
X-Proofpoint-GUID: W5srdLyEWY2IyeppJh8CvVbjG-NFjBNr
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1984ad cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=p57eomuFyLL_l03gmjsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090061

Just a small series with a micro optimization that I had on one of my
branches, which I'd like to send before it is lost:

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

Heiko Carstens (3):
  s390: Add _ASM_NOKPROBE macro
  s390/alternative: Define ALT_INSTR_MAX_LEN
  s390: Use static call trampolines unconditionally

 arch/s390/Kconfig                   |  2 +-
 arch/s390/boot/alternative.c        | 16 +++++++-
 arch/s390/include/asm/alternative.h | 11 +++++-
 arch/s390/include/asm/asm.h         | 16 ++++++++
 arch/s390/include/asm/static_call.h | 59 ++++++++++++++++++++++++++++-
 arch/s390/kernel/alternative.c      | 22 ++++++++---
 arch/s390/kernel/static_call.c      | 22 +++++++----
 7 files changed, 130 insertions(+), 18 deletions(-)

base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.53.0

