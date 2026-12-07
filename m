Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644764;
	b=0oCi2SBINA4WgaG7DpPZ96I1YUAdq3RDBtIxDBpukWG0+3A0pbxvAMmI3og1MQY4LQZb
	 uTvln2op76x+ADY+DLrTQgSD01wk3Sc1vuV9JIrG6s0dDCw6C6iCbMfuLy5KNA86VoV6q
	 YA1MFvPXV/ZOAtQpfAdLD0xHyc5s3nuDFbY3gsDw1mVpOV+QY5p1TNv0zonyhO9EQdVA+
	 PDuwPjksZ1t6tTOKeHW9pQiRehixIAOXMIW1lwlDpSiLzYufsVEOH8p7nTsfhcqKRo4Y5
	 XCaxktGh5EghmgRYAQ5nxCu6mdb9HeybUzxjj5G3Gj8dx/ndjgBSibPT5prsozW8ygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5uyhgxoBXpRihATeOaXgn/gdF1k5N4oUtvVPcwJ9p8w=;
	b=Tz1SE9EBgtKYUYNHOlkTI70jZkmhjonSjKsTyEQsvtdag/bpRm4IGAND8OpXIL2AY5R7
	 /0HTvnlr0AYcYou5qTnZCa5Q6dqprrAGxUySogM4j/o0ABW20Lggjb6NZOrm5BIQCoMQ6
	 rYifNieZ4TRvFHaz3XSHTdH2e3+fYml/qebe2yiaX3/djMoNV+MyfU3+EdJbT6lqM+lXH
	 dGPskaj+Rc7JQoy81qYw7+sNk8bW6c+2ghzOCKkYbfsWtf/aopQvBaGYDWdYknC/0bsks
	 4ow146Jjk2qLmJx/feHyIuBNq9dW3E1R76Hu6FtBb14hJryNFIrFMC/oHUI71I/mFvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DOV62cka;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0EA606C65D;
	Mon,  7 Dec 2026 11:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0EA606C65D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DOV62cka
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUK9N632857;
	Mon, 7 Dec 2026 11:59:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=5uyhgxoBXpRihATeO
	aXgn/gdF1k5N4oUtvVPcwJ9p8w=; b=DOV62cka3363WJObkD8XeUZTmdfCOc1X6
	0qC8DcrgzsWCD9KEgbs261pa7HFm26wNj7W2LDSMmajgBZJnJA4A4wQYiPfkC/du
	ro2hDZxDkWpSKEBCqZ1Zv0YUE0uTw4r5+Uf45lJvNXyytX7TYa1sW5mKH/1ang5E
	17hVkupEotqIzBTwuc8Y4FvbLqZ9ZaCmfHJtCkBcubCgu8lK2BfxdkxQtml7KNM4
	fnafZOLHnDi9gaxfOMEQcGYGxXqj3E/b8AVzkGI0cC84nzJLIRdqhf7OKAQzXAF9
	2PK50+971GWLN7TS+44v6CT4/rsVAFOa8FRmGy2aVP9yQC+mAcuvQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7dpcy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:20 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYc4S1243180;
	Mon, 7 Dec 2026 11:59:20 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gvs0v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:20 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7BxItm27918998
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:59:18 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 02C2058056;
	Mon,  7 Dec 2026 11:59:18 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 10DBA5803F;
	Mon,  7 Dec 2026 11:59:16 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:59:15 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v2 2/5] KVM: s390: Fix race in handle_essa()
Date: Mon,  7 Dec 2026 12:59:08 +0100
Message-ID: <20261207115911.155224-3-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115911.155224-1-imbrenda@linux.ibm.com>
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXyxonhG1IAekb
 De4MeSzx44LyPdBEquXJQGZdr9TyQIyt67FGj7/M/Obxu4gi7B5wO9MfYkn6H7muAtkd2WmJ24e
 JzZwgtFwdlCa3cT5mqVmJxxix2hl6OaF3Ch/wEMDeMkEZS6ZxLQqzKpPYS+53yxGeYaQPZW29vt
 q0ehm0Fd3dcHHTol3BxjgaPi5HvMdeqZLTeqcVZCyht1uJ1D8kDJjcR/X2MWqM7ArYXK1Mwt012
 UMl8V3AvmfL6VCWCK1wc0DP0+3Oob3DiURLHpzQgK9M5Gm8g+nFNXOqms5YBQkszUtgsiwl0T6h
 yrhJbSfLSicFdjIpJQLvvwAHkWOHaED/a4rTPj4Q5xnKPvXhDGWuQDCGj9SQzQ2tcPN1tVyc8ZW
 lIQPcZbf3+NTTdCgrr6T6oSj5PMIxPzBoLMqOlPpocxxTGBcw+XxP9X6SSJ7QM+ZX6eWgB+a4of
 OK+PEt33JelEfdUGT5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX2cE7GLspcfyn
 GxAu2nGtkHOICOoM3But7uCFM7tgrhTPxQ8PSrZXtxUQCTLwQeHOLJyxyDx2OOoNHSEB17v6BpO
 Ls2Dqdq+PDZyn8D13s6UfCrAGfaCVtE=
X-Proofpoint-GUID: NkhF2IPIeUq_tkeTTggtJ-qdX5aqTAvt
X-Proofpoint-ORIG-GUID: NkhF2IPIeUq_tkeTTggtJ-qdX5aqTAvt
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b169f98 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=MNdBckXGTWS308DXL-MA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035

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

