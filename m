Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386231;
	b=FGRxyOZrDPkr738P0+Ev/rPgBq29CuL7OT+Dvu29hZssiibAyVi54xO9/oEjJzZVJEH4
	 YAgXwtIM2b6BNE/lYZXfC2OUiVtpNK541HG+tLYBu3jDLkQRNaR3+EeVCgvLVsBWUXY6K
	 9nqLRyk5pbA8ZrrS0ll0ZhUUNyadtSvTLM2dMm0uHS2ceOsQb/8CLzhDJp1w9bTuOrbx2
	 RzH+kUk2Y6Ln3BpuFQosdJUvi7vLLyrbJ5lOJsS99ssemBqS10esly2ywrltRsQwZxX6n
	 kLsmjgHUo8Hd+OzFDR+Ani4CgRZeX/+nwPfZyrl0FYVDENciBh128W6q8Ncrc6kO2xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7jsYKODr8fdUbZEBiSoLJJ7iUI03YEPXtxoXd9c8AQo=;
	b=xS4+vBqjXUyH4uVcv7LGNSdGqXJDDko6aJehRJOxjRnSeTmNKVe/NJVmCajyyVsztlKT
	 pMh0otm6UL9DbgyBZkYTujR0VjeAguYpEBoA42wuEc5U/LYRXHHpwTtt7iv9gCDdWIG5U
	 aljovxbPJF/Oqo7H+Qqx5LRhs9lRH9VW9kSq7EDV/47kRBA/ZRFdUBKqIcuFO+98m6B20
	 1/OyFmO5cd776krOcelBIxVM1+IyRnGwF6cCUaMUISxnj1zv4a8n7vrNtsSxv1dRYUW0Y
	 ZvKL1O16CI0LSkdX9Uo47XwpssEoKPgpR76DrIbbJdNGAAeDDj6C0Ir2UPEFZWM7sFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PkGtTLzQ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A8C606A332;
	Fri,  4 Dec 2026 12:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A8C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PkGtTLzQ
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZ89j2141341;
	Fri, 4 Dec 2026 12:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=7jsYKO
	Dr8fdUbZEBiSoLJJ7iUI03YEPXtxoXd9c8AQo=; b=PkGtTLzQUQeSJ3HjVDsJ3T
	M7yZwMov+QnaqqmQNwA9waCFQlzGw1bVQrslnYYiZ8YraBPbskGt9UsQz2lgHLxC
	rDg/sjXUZueBEsCwxXGxjm3H1PLqKPzowGD1bdLFmm7b0g3Uri23SiyBhSuoZzlv
	1fon54K77VeWXDE9dxo9vkRVdjjODuOZMK4/yFd1L0jDnHnPodmKbfh1yqBRtMku
	DrPb5wBe7l/FjSCn/RP4S5ST869nQkSyMPDus7HNmWeqyYLA9byiYqac7I6GSIHd
	mtkE9reUFasojEjJ9M7I8z42qkeLDklR52xAPPKZGgfpQZKVUN37bGRj5d27h7pg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgc1g8a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:06 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJF7O2050922;
	Fri, 4 Dec 2026 12:10:05 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9cr2m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:05 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CA4tq64422174
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:10:04 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7555058054;
	Fri,  4 Dec 2026 12:10:04 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 04ABC58050;
	Fri,  4 Dec 2026 12:10:00 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:09:59 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:14 +0100
Subject: [PATCH 02/10] s390/sae: Add sae_entry and sae_exit symbols
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-host-irq-v1-2-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        Andreas Grapentin <gra@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2563; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=ia9wFO8uoyOeSgjVu2HjiScCViqKGPxSF2pUM91NBR8=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq18AZrxD6B/WtedqCDACso2iYWDvOvtVI3rC
 WhTnbbRG76JAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKtfAAKCRB1INbdJPJK
 J0vrD/481qi0QPVrvumc9LayJij5lCy6CrzvBBFR1+DHW2r+3Hl3tXSx2oFjNK3pS9a7o/6qfWn
 IVDR5v22PKqgJvVXWhw2JWXp2ZDRSZBETBR690dylPnLJ0NEhlu6YzNitNzheFcy8I4QTyVXvKp
 tNbrMx/yYCfVLG7ywE+4pdDEfOCijn7FJOMnLUVyPRSRSsbsugaq8OK/v/aVIKl69Q7BtY6YQt5
 safJwJS8+tdVwl9dHq+4bsAuIAWCWMCaKKtC1hcdRtctM3wrbqsmTD1Ym7eh83o0L2hWoluEv6Z
 po3uypaI3kzBP8P77Hi1DisJlC93Rl9SdcZM5UEuItdrqugNC0H0Ey9h0WPMxO5OTQh/MXZGnMB
 XuYhpAPWLlFlfajnixx3lSulYf6MAtUJiIlBekRBM5kPt+NUdcbqIim6FUJySORdFQmHE6dUhW5
 FNq3oX9rB0DbGqWlaljzfuPDkEP2GKc0koytGr6LhTEQQ5go24mCQms9Rp03BN1f4n9oYfB/irA
 AZJxwHcumvNTOH6BZwSgUmRun3G5mqXRT94I9bkXACGri6UpLfQAf0rVEH9I1He660qM4lwN46z
 /cExxkDNAVpu+vJ7xpXu/zW6gxfovaEJ18JVl8AsKtri5/TiymOEmZ0Qh0NfAfZ5muWIApF/Blc
 jAYr5UsFh+tMNEA==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: cQq3mzRfDd0Foo-fES2cG8BBAtNZxkXT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXxetovBG1trcy
 wt8dA8l3mCR9EiJNuaQN+Uthqlj6M+JWCePWC9LjOTqA1K3fjo2LVpsU/vOEaPbsRceCGuy2zcF
 Q46DxF6ZpZPbyhD/HKO4S/YQoktHEA49Sxq7tQY6SxuRXkHpFsGreqqsUg7NFfUMOcRIr05QU3G
 /R2xWWFbdXuSf+YRCRR56RGJWjCArKtrAUkygAXK0ffFh/ckKswFU8bqZMiRbH/f4ISe6MWbKlv
 qwzIX1Sr9Ik/PNILpDJb/cJqjigfKBLNRrO5fkxDv0NTJ5aC6Eo7YdQxmnSRF/MHtxYn7Be3i2d
 GdNldtBMUJMdZHvpHiqzfeM/xn6DzndJYpz9WfphJgDHJdtF+qSZTdMghi2H9PEBn3wrpuFhtUt
 cs7ns1vkM0hwRUGjdqPQ2tNx+9xSCEwfJ73Sm8wx9VfWm8TxT7uyosEZ0w+iwxzSu5jHRbb1pOJ
 QLkplopeWMnp3TXL3jA==
X-Authority-Analysis: v=2.4 cv=A435rKWG c=1 sm=1 tr=0 ts=6b12ad9f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=JpPu0luzR_DOlGsMEdEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Y1Pv39W-UAafch-3RVxI0or6zSt2X_dD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX3IMs7UxqWIGt
 acxTUTMDD9T7op8NJElTvdKB2W0b6TVE7hKNX4qiqvQhOr2fxmmadf8AlzFJJCUUJkQ79BVnsaF
 LI5UCwFBDwi6NZ6lQqJQ5FDCPS6U/LI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 suspectscore=0 clxscore=1011 priorityscore=1501 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048

From: Steffen Eiden <seiden@linux.ibm.com>

Define sae_entry and sae_exit boundary labels in entry.S around the SAE
instruction and declare sae_exit in asm/kvm_host.h alongside sie_exit.
This allows interrupt handlers, machine checks, and perf to identify
when the CPU was interrupted during SAE guest execution.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
---
 arch/s390/include/asm/kvm_host.h      | 3 +++
 arch/s390/include/asm/kvm_host_s390.h | 2 --
 arch/s390/kernel/entry.S              | 3 +++
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/s390/include/asm/kvm_host.h b/arch/s390/include/asm/kvm_host.h
index ac3440a617c1..e689abac5b32 100644
--- a/arch/s390/include/asm/kvm_host.h
+++ b/arch/s390/include/asm/kvm_host.h
@@ -9,6 +9,9 @@
 #include <asm/kvm_host_s390.h>
 #endif
 
+extern char sie_exit;
+extern char sae_exit;
+
 #define PGM_OPERATION			0x01
 #define PGM_PRIVILEGED_OP		0x02
 #define PGM_EXECUTE			0x03
diff --git a/arch/s390/include/asm/kvm_host_s390.h b/arch/s390/include/asm/kvm_host_s390.h
index f7802600b3fb..6fc38813bac5 100644
--- a/arch/s390/include/asm/kvm_host_s390.h
+++ b/arch/s390/include/asm/kvm_host_s390.h
@@ -701,8 +701,6 @@ static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigne
 	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
 }
 
-extern char sie_exit;
-
 bool kvm_s390_pv_is_protected(struct kvm *kvm);
 bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
 
diff --git a/arch/s390/kernel/entry.S b/arch/s390/kernel/entry.S
index 14dea207b30e..8ef6fc13fc08 100644
--- a/arch/s390/kernel/entry.S
+++ b/arch/s390/kernel/entry.S
@@ -258,10 +258,12 @@ SYM_FUNC_START(sae)
 	stg	%r3,__SF_SAE_BLOCK(%r15)	# save sae block for perf
 	stg	%r4,__SF_SAE_VCPU(%r15)		# save vcpu ptr for interrupt handling
 	stosm	__SF_SAE_IRQ(%r15),0x03
+SYM_INNER_LABEL(sae_entry, SYM_L_LOCAL)
 	.insn	rre,0xb9a50000,%r2,0		# Start Arm Execution
 # Let the next instruction be NOP to avoid triggering a machine check
 # and handling it in a guest as result of the instruction execution.
 	nopr	7
+SYM_INNER_LABEL(sae_exit, SYM_L_GLOBAL)
 	stnsm	__SF_SAE_IRQ(%r15),0xfc
 	LBEAR	__SF_SAE_BEAR(%r15)		# restore breaking event address register
 	lmg	%r6,%r14,__SF_GPRS(%r15)	# restore kernel registers
@@ -274,6 +276,7 @@ SYM_FUNC_START(sae)
 	BR_EX	%r14
 SYM_FUNC_END(sae)
 EXPORT_SYMBOL(sae)
+EXPORT_SYMBOL(sae_exit)
 #endif
 
 /*

-- 
2.55.0

