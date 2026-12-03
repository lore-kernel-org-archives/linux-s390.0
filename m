Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314535;
	b=PVg6nkZ++4XZCzuVVd4b3+jWg16xJHnbcbI5xlIPFHuVAGXUL/vE6g8a260Mv7xaDU2w
	 Er9sqMhYCBvIkhbcVJJuTp2230j7HD8gixPcNSKfW926ZBfS0IVy1VfietCJAY8HZMurx
	 6CgESAx+QvaJKCzqHd8a1Do970AvTbXHDsZUwdTi8f1N51hryrrbaV/ckC7VVGl7B4En0
	 yEQ3tv0Z92XDTE6h9jpk+A6UDdpHPfj4UpqqZToVQR06x1DC7gYKgrArvqP0wktIxBiRk
	 mNJeerhzHlDQDcHMJh9kpHFu0ZYRYEWPTy5t6OwX3GtQufran1zg0p34d4O2oMqWPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+D4CHOU9H4zZx+8SlO3Xyhgfse2WvjhMwUTb1kO+Xr8=;
	b=a3TGsg+AZbjS+69jSPzDqSfO2AjChCfPpmwzWV2PJpNXEpFOap/8Gyc1QRYwWvObn1DS
	 iDgpocXehnKWQApf6oQcpXiae/duu42uVmONzGQNNNWKppvSViLAr4YQYxk7qt1IHXMDa
	 J9QsLRKVnCyRp2andFEgIqr1Yz8mfbjJtU7FJPQt3WMzLWguSwOVIpRZKVDS1UmCv5rbN
	 TxGUen/eFJ6IxIgd8Kk241sj+imx2A4jw1R1EvW3SpP02Q1PpaqrlEWlohazK/L7JC+hZ
	 ZQQTn8KFzfeMkNxkJp3WJF0Vs3HIdp8Fo3qcyL3oWFX8VFQH2b5vf7V0gzQ7XxMPBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ebKkry1G;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6DF606A32C;
	Thu,  3 Dec 2026 16:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D6DF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ebKkry1G
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3G4TDR3847722;
	Thu, 3 Dec 2026 16:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=+D4CHOU9H4zZx+8Sl
	O3Xyhgfse2WvjhMwUTb1kO+Xr8=; b=ebKkry1GayNADJ4oa2YuLBZHUPGpJGhra
	1hfsvqhN3sbyVEg9sNlP0wpAq8LF8USO2luNK/ruVPzzZo6C/cBUSYiOqtOUMykO
	pcVFGY5BTxJBWxLlZY8ecB9fNrDKBoFJ1wqnBjgGhTHKusAYtQqsT/6c0LpHT68D
	Sb/lbR+v28sCCXHRTpqyYS5rosvx3cmXyKoYH4Gty0pO/jobfJo8vbfKzGYA9mZI
	NqTT+UdzrKpPc5Xb+rH1uPFdRbCKazlkK1q9cXLNZTN4URlgqP6zBROs1+DWaG2e
	o+itA9J4R5scKB2kDE3kg6AOB6QOU70VxZ32neBmwXlsiDu1KTqUQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp67u6n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:32 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fp6GN017126;
	Thu, 3 Dec 2026 16:15:32 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsewb2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:15:31 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3GFRAB47186372
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 16:15:28 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DADFB20049;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B9A7F2004E;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 16:15:27 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v3 03/12] KVM: s390: Small miscellaneous CMMA fixes
Date: Thu,  3 Dec 2026 17:15:18 +0100
Message-ID: <20261203161527.188235-4-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203161527.188235-1-imbrenda@linux.ibm.com>
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-GUID: 12PdSwpZTd8gSCXIuUMiND6fHc2_UDs1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXzBuSlGYDIy8F
 IVlW5PUKKuJCInSXzdhAMxkYbFl1i3aWHNnqzM0ARjovFZUNc2zcK+5mB7iQUsnPl1888popTz4
 u4xacI7fTH9H1qPHCU/JC2204bFMv6E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX0AffR8r/VoDT
 7jNGO1BX1Lgc40I/1e8GGAgGfRmNdXSa4HaoNgmMLwyi1vs2k5BSTurYngPoIzPleERmhqN2yd8
 zapFrGYS8fOG501JS+RyOLX8lKxhFCL0Y7kgtkBYlijoyZfkIisaNr5YodwZNLNFU+cHjUtlVdV
 nS4eHskHshDZA0HWpyN9e2vl1C1qdA7lvwKJ2IkQFGDMc4bDDAltCVu8hCXSo6lmX8lyyjuuogc
 Wdk0Xaz+ouhcMkYMHf44cmcdlJ7jCcouOP12E7tWu6ptfQeQAq+KEjQdktUKSA/L5VAj5t+aX/9
 rDfYlCzdxt5nTnjk3zP8aRxTWoK7pCvACk9rPS+hSWyp1UQVWWiCSDG43Z8XC3vCqf7BQJ2DR0a
 kIH+j95MX+TxD5C43zwl2SZANmRFaiU3UDyhvv+iiNn1BbdJEVEKL4XsBjes6tYYeVs/23hM0wA
 rrCU+wDFOV7BFlj7fiw==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b1195a4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=mGTAQ1HydBjmFMawsAEA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
X-Proofpoint-ORIG-GUID: 12PdSwpZTd8gSCXIuUMiND6fHc2_UDs1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

Set the CMMA flag also when the first ESSA instruction was performed in
migration mode.

Set the CMMA flag in kvm_s390_set_cmma_bits() before starting to set
the CMMA values, instead of afterwards.

Fix the stale comments in handle_essa().

Fence UCONTROL VMs from using the KVM_S390_SET_CMMA_BITS ioctl,
returning -EINVAL.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/priv.c | 14 ++++++--------
 arch/s390/kvm/s390/s390.c |  8 ++++++--
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/arch/s390/kvm/s390/priv.c b/arch/s390/kvm/s390/priv.c
index f22612a127c9..4b590c09240c 100644
--- a/arch/s390/kvm/s390/priv.c
+++ b/arch/s390/kvm/s390/priv.c
@@ -1243,19 +1243,15 @@ static int handle_essa(struct kvm_vcpu *vcpu)
 	if (!READ_ONCE(vcpu->kvm->arch.migration_mode)) {
 		/*
 		 * CMMA is enabled in the KVM settings, but is disabled in
-		 * the SIE block and in the mm_context, and we are not doing
-		 * a migration. Enable CMMA in the mm_context.
-		 * Since we need to take a write lock to write to the context
-		 * to avoid races with storage keys handling, we check if the
-		 * value really needs to be written to; if the value is
-		 * already correct, we do nothing and avoid the lock.
+		 * the SIE block and in the gmap, and we are not doing a
+		 * migration. Enable CMMA in the gmap.
 		 */
 		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
 		/*
 		 * If we are here, we are supposed to have CMMA enabled in
 		 * the SIE block. Enabling CMMA works on a per-CPU basis,
-		 * while the context use_cmma flag is per process.
-		 * It's possible that the context flag is enabled and the
+		 * while the GMAP_FLAG_USES_CMM flag is per gmap.
+		 * It's possible that the gmap flag is enabled and the
 		 * SIE flag is not, so we set the flag always; if it was
 		 * already set, nothing changes, otherwise we enable it
 		 * on this CPU too.
@@ -1264,6 +1260,8 @@ static int handle_essa(struct kvm_vcpu *vcpu)
 		/* Retry the ESSA instruction */
 		kvm_s390_retry_instr(vcpu);
 	} else {
+		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
+
 		scoped_guard(mutex, &vcpu->kvm->slots_arch_lock)
 			scoped_guard(read_lock, &vcpu->kvm->mmu_lock)
 				i = __do_essa(vcpu, orc);
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 4ef7ca960b46..09c43770296d 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -2349,6 +2349,8 @@ static int kvm_s390_set_cmma_bits(struct kvm *kvm,
 	if (r)
 		return -EFAULT;
 
+	set_bit(GMAP_FLAG_USES_CMM, &kvm->arch.gmap->flags);
+
 	do {
 		r = kvm_s390_mmu_cache_topup(mc);
 		if (r)
@@ -2359,8 +2361,6 @@ static int kvm_s390_set_cmma_bits(struct kvm *kvm,
 		}
 	} while (r == -ENOMEM);
 
-	set_bit(GMAP_FLAG_USES_CMM, &kvm->arch.gmap->flags);
-
 	return r <= 0 ? r : -EFAULT;
 }
 
@@ -2991,6 +2991,10 @@ int kvm_arch_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 		r = -EFAULT;
 		if (copy_from_user(&args, argp, sizeof(args)))
 			break;
+		if (kvm_is_ucontrol(kvm)) {
+			r = -EINVAL;
+			break;
+		}
 		mutex_lock(&kvm->slots_arch_lock);
 		r = kvm_s390_set_cmma_bits(kvm, &args);
 		mutex_unlock(&kvm->slots_arch_lock);
-- 
2.56.1

