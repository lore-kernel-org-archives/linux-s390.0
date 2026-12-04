Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402273;
	b=jOFeSVwSG6K2iO6AId8AzNUtw2nrD2pK8B9nCUOuk0vVfC+kS0W6sJLVgoo4t13A3TvE
	 TLztbvLJbOI6clA6MRYm9KNxhnj4nkLo5oFCP5EKjwR2oSTmTLVAJ35FM0NsY2QQ56Gif
	 99yrYlnQF2d72XyPmD3ZGKBQBdeK4EuMXYb4lr1FF0UE+Qei7JlckJSQNVfULtKa64FKu
	 JLH2gYZ6AUs8mlXexqqRMTSyMJmuCw4HNQ9ZckGPUwuD+0ZY+mBXvTgbG0au5OGOokQV6
	 FZlVjFjzQq4rdNFF4Z/jG+U+IjdWmlHd4sX32rjAINZCn8moLsOoZCQuBwRGlgQrkwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5uyhgxoBXpRihATeOaXgn/gdF1k5N4oUtvVPcwJ9p8w=;
	b=Lbm8OMcWgV4MsnmdU5ZliImXxhLfrxV1RntAGq0U3ezD51z7LmrhLWntBsr1+YJaUr5E
	 q1R4YXF6bWwgICHZvrxd8gkLDX3WvZX6+qo0pIBw+Qc2EjflR1UINnU02gpzDdByTDpEI
	 Fqtv9i4ULNiAPIlf8sJmoxcG322C1RVXvJoTphRAdbnuprg9sMjlIrGhO40E06YC80Qkf
	 HSluoTNMFZBynaeoiFxtosnwYDxY2B8SD5+B/QAGqUAC4eM0q6VxA8MgvMywl5MwEVJch
	 0BccQP/DXumVgbf383f6Uo77w261vMSG7CAlN2/1J2odl1ETo23IQUBWOQqubMiDjOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Gfx4Fk+m;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C01C606A322;
	Fri,  4 Dec 2026 16:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C01C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Gfx4Fk+m
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYbsF742837;
	Fri, 4 Dec 2026 16:37:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=5uyhgxoBXpRihATeO
	aXgn/gdF1k5N4oUtvVPcwJ9p8w=; b=Gfx4Fk+ms3BwG+LT3HDNkGP1ruc7EfZPP
	YhEMjfZPb051u8CfFoU0sxJsSgLrM0lvlz3Z6ICsWCjDD7spMXCFOpJtDEOK6rBe
	Z2QRwVpV827K9l9rYLOAZ8B2rv4gqcDwqHoVMBCD1oax+++YP6WilSV/tmEBGfnx
	VEgaMM1dH8iaF3mZlrAGCCifGBRJXeJ/CsW7BUzJHmakP0Asot64qKtDF5WEtevv
	RSAvHLAMsodlRQJRM2Z3lYro0JTz14YxJp0f/PB7mJThLjV650RxCULfHQAaVSs6
	gf+8oAsMdkCz/RPwEaUY2ix4GhaLnVqJyRe9g+QHK/nxt9xYdf7zA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgctu20-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:45 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYHOM1125036;
	Fri, 4 Dec 2026 16:37:44 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9u9dx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:37:44 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4GbhVC59769190
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 16:37:43 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4050B5805F;
	Fri,  4 Dec 2026 16:37:43 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 329845805A;
	Fri,  4 Dec 2026 16:37:41 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 16:37:40 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v1 2/5] KVM: s390: Fix race in handle_essa()
Date: Fri,  4 Dec 2026 17:37:32 +0100
Message-ID: <20261204163735.237528-3-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204163735.237528-1-imbrenda@linux.ibm.com>
References: <20261204163735.237528-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: wU11jR8TaeGL04uDphZ98T1GewtmAY2s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfXyX+Q8ZEudrjP
 +Qp1UEWlIm+nlCPfjiBHnmzOcf068cpmF933hYt9C7c0CPi9RmT3gb2Qkh1bD9KjUHyDc9XmzvT
 /7uELjxld1m82QLyA6Q2GGNnzFZvxIP1TP7TwSQw9l8mZpaP0EPHCG0Zq7ucoskAG4zOCBrQub+
 ttGhjKF3e/Y2mTCnsfPHL4o93kbkQujbvO5LyYlRFKDuJBdRS8pgmO55ZmIdejar4vuqu62FFHV
 UxxDP0YOQ3aG3kqD+wNmvU8vywgyrIWJHkP+7zjPUz0OqbVdmnQaiZ1ZLwHKCjBvf1dAlfupd42
 1bJpxMc+bIGwYAS/Fx3fNqFRxqHM5HQeRQD1yAutZA3Gpghe3PatTr0aPjBYI/zK8gK29Xy8onn
 LuZzTAy1Rf6vW2DLVQLxSQNMP9oEoXUi3cvuwk0a8/dh0vCCk07biKr3H6G7/qAmQR/qgSJRtpo
 4Huw+mL00xoW2I7V2eg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NiBTYWx0ZWRfX4IpjXxkPdtvm
 AscoruYiCXOzSzxF4PKYn4EYXtxiT4nRgSJUyCPap4cPQQSNUcAm3nF3veD9X2IS1dcEcRSfhk4
 Z08SDjxcHxN0kNA7Nrk322uOiUDT3dU=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12ec59 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=MNdBckXGTWS308DXL-MA:9
X-Proofpoint-GUID: wU11jR8TaeGL04uDphZ98T1GewtmAY2s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040066

The check for migration mode was performed without locks. This can
obviously lead to races.

Fix the races by checking for migration mode again after taking the
appropriate lock.

Fixes: 6cfd47f91f6a ("KVM: s390: Fix cmma dirty tracking")
Cc: stable@vger.kernel.org # depends on "KVM: s390: Small miscellaneous CMMA fixes"
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/priv.c | 34 ++++++++++++++++++----------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/arch/s390/kvm/s390/priv.c b/arch/s390/kvm/s390/priv.c
index 4b590c09240c..4bde27555a87 100644
--- a/arch/s390/kvm/s390/priv.c
+++ b/arch/s390/kvm/s390/priv.c
@@ -1240,31 +1240,33 @@ static int handle_essa(struct kvm_vcpu *vcpu)
 						: ESSA_SET_STABLE_IF_RESIDENT))
 		return kvm_s390_inject_program_int(vcpu, PGM_SPECIFICATION);
 
+	if (!uses_cmm(vcpu->arch.gmap))
+		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
+
+	/* Racy best-effort check, needs to be checked again properly with the lock */
 	if (!READ_ONCE(vcpu->kvm->arch.migration_mode)) {
 		/*
 		 * CMMA is enabled in the KVM settings, but is disabled in
-		 * the SIE block and in the gmap, and we are not doing a
-		 * migration. Enable CMMA in the gmap.
-		 */
-		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
-		/*
-		 * If we are here, we are supposed to have CMMA enabled in
-		 * the SIE block. Enabling CMMA works on a per-CPU basis,
-		 * while the GMAP_FLAG_USES_CMM flag is per gmap.
-		 * It's possible that the gmap flag is enabled and the
-		 * SIE flag is not, so we set the flag always; if it was
-		 * already set, nothing changes, otherwise we enable it
-		 * on this CPU too.
+		 * the SIE block. Enable CMMA in the SIE block if not in
+		 * migration mode. In case of races, the ECB2_CMMA bit will
+		 * be cleared again when KVM_REQ_START_MIGRATION is
+		 * processed, before entering SIE again.
 		 */
-		vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
+		if (!(vcpu->arch.sie_block->ecb2 & ECB2_CMMA))
+			vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
+
 		/* Retry the ESSA instruction */
 		kvm_s390_retry_instr(vcpu);
 	} else {
-		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
-
-		scoped_guard(mutex, &vcpu->kvm->slots_arch_lock)
+		scoped_guard(mutex, &vcpu->kvm->slots_arch_lock) {
+			if (!vcpu->kvm->arch.migration_mode) {
+				/* Retry the ESSA instruction */
+				kvm_s390_retry_instr(vcpu);
+				return 0;
+			}
 			scoped_guard(read_lock, &vcpu->kvm->mmu_lock)
 				i = __do_essa(vcpu, orc);
+		}
 		if (i < 0)
 			return i;
 		/* Account for the possible extra cbrl entry */
-- 
2.56.1

