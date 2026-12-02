Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237451;
	b=G8tNNSaXxxhhaH7GQM9Q8tOvd3eQ2TyOQ0mudet0CzPH8AItOKcNeOEwokVouOKZ6/bT
	 2Jo3xx43n+EtF+AKpiP7pOYJ0As1QOKYui1N/GDkkEneBF2SL88fC5U9QCRtuESbuMnQK
	 4iDfekwsR6bpQEd58mePZot2NkDySdwZVETyzMVi/dSALe4g93kL/06ci+PWCxiIhf+Vd
	 aRd2nfM7cun8avTzDWePKC2gJ/jH52J0h6bCRjyMBcSe0VYFa4Mvan7x33fWe9kAAMsBz
	 /mBKqQu1SM6E3vZTHlj/MuXWPkv6SwHR51sfzk82u9dmr4CaLczdFr8eA1d7wG1v3ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=URWcTBeOq8TayLbNWPt+26ZLr5S2v7YWdVtd7SfJ0lM=;
	b=HinSRV6O8afU6TrtpB2JRBZRpd5FkIKfiZiiR8rMMqmrn8R5JcIaT91Gn8VV4MYVVuEY
	 PfFrOs7i2nz/iUiZ1FUDURzGvfRTRDWIv7PwewwNWYZc6m8XRIUGafyXWLpB7TTv4GDFp
	 yRX6vr+oHU818ijxXRmjb/KRtuouJD8Pu8DukUrbU9Xi7XYpsAStIjtngPnmbUW9KBSCz
	 cfWSPcvFvyL8VA78oW2NypWP7gm8AhEknVG3WjCMQlk8RBSl/Lo4R/4bp6gydauZWypqf
	 bRWkpCByEKpIXJR1xuSp6EZSwVFVmxDzhtqrbxSdhPl9zw8bc2RS4cDBjLyezW+Ring==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oFdroqfh;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D506606A6A2;
	Wed,  2 Dec 2026 18:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D506606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oFdroqfh
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I54IO1191048;
	Wed, 2 Dec 2026 18:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=URWcTBeOq8TayLbNW
	Pt+26ZLr5S2v7YWdVtd7SfJ0lM=; b=oFdroqfhC1HSPVzzk2qUbeI5DX5PNDNtt
	QSfQGgqsjsK6ifFaOx5prrkmdeAlqsqau7ffcGDRR5N+K1FUZjWasBBb+3TK5ZP+
	PCiedeldBU40nY4giibSEPNsb1y1eNd11GTlfAv/tggYxXkm2J9u0UlNMoeWbu7c
	PdWBYJJVOH3prhgfs9XQ7mq3ezCjwCQ1KOed+XbOvruM+BNesuqNMtDGJDT5hbm2
	8QHY0uYoQumEsJd3P3E79RRabHUolvLhTTm8IlLavntj4eKVJjE7HRfhyCEqgvDX
	eXf3803xoKmar7QqzrcGgfw8MgJP/vnhKeetT7jLJWfIQHkGsXr5w==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkub78w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7RQo3435279;
	Wed, 2 Dec 2026 18:50:25 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnpe4q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:25 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoL7C46006638
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:21 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B106B20043;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F6F22004D;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 03/12] KVM: s390: Small miscellaneous CMMA fixes
Date: Wed,  2 Dec 2026 19:50:11 +0100
Message-ID: <20261202185020.241132-4-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202185020.241132-1-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b106872 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=5-3MTohZz_1BHyESM-oA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX/AUCKvhiu0As
 wWA3GHXI99mL6qdzD11NcKppOkvU/ruryYicOMUqcenBASvQdlk2Hx/sdhva9akmWo1FPZ7zuxh
 KAPN74+mwxOTu6VnHkHqbgQv45vroAf98hSzR+vRDvTCLxb8LfolBI400mEBIm0eYeu+KLKH8x+
 lHQzmD3ICaSi8fMJtEPZH92nL2gI4UTLRXFe1aTi4CtG51yGXo3RGAEgvDnJsz6158sLgz/o0A/
 UbJvpspVOXp2Wx4USfQgy5GZKfP3gXus14KqAWbZ3saRbJxVVqUXERoxtpewWIskwSeDBFAzswn
 dLRR/pz//evR6jl8Byh4dbHkpqK4LHSLZ4XTzrstcD8KwmHJU8CW2uXW1vqQZHSNKAb/PLcO2Fd
 1nCkC1xQZ7hKUjoGk+Vlol2VQlcKbFMpbRqu1BCwsx4sDWvt/vq/UJAAm9INQiDeRkhntcvmImO
 e41kfXgj10eiKyjG4GQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX4fxo90Wnoc4x
 PTz2UOLzX83+172jmDpY8vqdMh4x27GnPUjNMpthikVJxwnv+IsxelG3G5JjDRKSkDuOWACrYl/
 93DGadktFKdbYns6KBn+X/NyrGZFcPw=
X-Proofpoint-ORIG-GUID: yIWpakrdogiKInjlmM8fCUrS5FVVEhZW
X-Proofpoint-GUID: yIWpakrdogiKInjlmM8fCUrS5FVVEhZW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020074

Set the CMMA flag also when the first ESSA instruction was performed in
migration mode.

Set the CMMA flag in kvm_s390_set_cmma_bits() before starting to set
the CMMA values, instead of afterwards.

Fix the stale comment in handle_essa().

Fence UCONTROL VMs from using the KVM_S390_SET_CMMA_BITS ioctl,
returning -EINVAL.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/priv.c | 8 +++++---
 arch/s390/kvm/s390/s390.c | 8 ++++++--
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/arch/s390/kvm/s390/priv.c b/arch/s390/kvm/s390/priv.c
index f22612a127c9..55fb1e3a8755 100644
--- a/arch/s390/kvm/s390/priv.c
+++ b/arch/s390/kvm/s390/priv.c
@@ -1243,9 +1243,9 @@ static int handle_essa(struct kvm_vcpu *vcpu)
 	if (!READ_ONCE(vcpu->kvm->arch.migration_mode)) {
 		/*
 		 * CMMA is enabled in the KVM settings, but is disabled in
-		 * the SIE block and in the mm_context, and we are not doing
-		 * a migration. Enable CMMA in the mm_context.
-		 * Since we need to take a write lock to write to the context
+		 * the SIE block and in the gmap, and we are not doing a
+		 * migration. Enable CMMA in the gmap.
+		 * Since we need to take a mutex to write to the gmap
 		 * to avoid races with storage keys handling, we check if the
 		 * value really needs to be written to; if the value is
 		 * already correct, we do nothing and avoid the lock.
@@ -1264,6 +1264,8 @@ static int handle_essa(struct kvm_vcpu *vcpu)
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

