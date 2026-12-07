Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663398;
	b=WhmyCefmHyBeLo1WOK/fsMm8rFA2GZg6XLWMwIO/mRCNpgjZ8do8+UrapSW4EJ1Z5b+h
	 VRW7CCKoDDH92ymLfY/PldS6nv6mI/zY7OYxt5/pl1k/rc2Y6U03TfD74BiFrZjnwaJXW
	 ppkBtqZ1+d+uyuhe1lUo4oDvLXSDomQCN8tZsDu1iuepI9Z/YebHVPhfU6YuRyhYZchhC
	 x1ANfxBWreva9HlkSZq3YELTw4v+gC9Wox1iO7MvW3+ESsgtKbeECt6WTGo63zQoK2l/s
	 dO3arAo946EhsiaVjfJWx2B1lIWYzrHNVX2gnaBKpZrfmy5almJJOK6pRT31fL7yT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5uyhgxoBXpRihATeOaXgn/gdF1k5N4oUtvVPcwJ9p8w=;
	b=g+vxS+E7eyY7a0JfeSr0+NIZbCT/adNTakWVl0f8DCBsKNU2HHuhiSzVIBgJw42ZcSrj
	 3RV50EZcYvBJpu45KA/mZuoLzEOwdVGM1yhZCAVRr6dplTPKrGZyTxLZHdlKTXgE0IluT
	 J8JpfRXvuQ8bIirZRhkS6JU4aAfVeJ3dgcJhNvinYSmYQCiSa9iX1WRm13tp7auLY1/Aj
	 Rmap1kNyaPOJ7+SJLjDgTA+CrCb+LaXlRz2kDbs8TEQh/RBGS1sFYsj/hoWFUKTjl5upn
	 7DgK6xj+YFGUTPsn0wtp8E6tzXMB5/BhE4xpgdzclewFHby7uqVodpCJqr0gtg7wc3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ILvD4+1o;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81975606A31D;
	Mon,  7 Dec 2026 17:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81975606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ILvD4+1o
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUhNf2672915;
	Mon, 7 Dec 2026 17:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=5uyhgxoBXpRihATeO
	aXgn/gdF1k5N4oUtvVPcwJ9p8w=; b=ILvD4+1ok+YOAX5BOkkRlmBF4G/EKIoKa
	cEG3xwru7mt9F7EGE2o6LnfzoS98mNGwUdWVl0fRtRoOpqNIXzE+SMpc1iOHj/QL
	oWX9CjZFneJt1Y0xcZs5Q0B/geEszdtdyf45zj/lD7i553nTXECYBG//xnad5YNQ
	NSz+papINndWyQpevwQutsEHRhcE54OErwXdL4DV24ak6jvCuiWx4B6UiLfj8fMG
	tCKUgOD8ri9Pg6N6sd0taOmbtR1AQF6bupPSDXxEicaolgcNd2ncwVBjnzF0/CHD
	ubsWX3nVpEujOapKI+npAmSsLFn5P2FWJFv0GVmqPi7+12xwRSI0A==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3syjd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:56 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYLqv012001;
	Mon, 7 Dec 2026 17:09:55 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk65pq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:09:55 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7H9rUm16974580
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:09:53 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7802458057;
	Mon,  7 Dec 2026 17:09:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A730458058;
	Mon,  7 Dec 2026 17:09:51 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:09:51 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v3 2/5] KVM: s390: Fix race in handle_essa()
Date: Mon,  7 Dec 2026 18:09:43 +0100
Message-ID: <20261207170946.56593-3-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207170946.56593-1-imbrenda@linux.ibm.com>
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX9b1UdA7RAlM3
 8IAxh/HavbnjPND65MlhedJ7VvA90aABAsBJbM/ZWLj+DNYSo7haIS+FVfdGlywtCoGIdVgJYEY
 3Y/O/Ik1DSaaMEAcTQgJ7cs7gRL3jEOfCFMNSiHaSoOhINZPVEwZtisBbwh58/jMAeSyacjCl6S
 GidjnlRfrkoJ7uNtcQaxVK87kKn3uZAVikN5440kpVd4q6UayOwhhLeYotznQR1/4EGxfQAPy7x
 39H4K0Cs43wRG5UvHuuGt4IyZca3Zu+gcfdacAo6Ha1SigAfwPy9vt2j6f2HzEuCzSqBQD3rwko
 Dn6aKpOBRKSdGcQCbYblEZYFYbaws1X3ffyBHp/Ed8VWBEEUcsV0ZwWzMYaSeEAdPcVZbT30bge
 FRWpA87wOHxfxowleTDlGVQIrfHHhaCMs7n66+WeE7XKxwGdI0z/5BtuWfmqQp/uNM+pVXV3bw1
 5Qo0cKzKCEqRkzEKt2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXxl2b0bl1mrSy
 Hhj/v4SEmWRzeMDf+Qeo0I/+JglHImZ3AtR4hM1Ue+dxdNP+Aa4sT2JgjH3VYNdd1lALmftBDxw
 VR+yQnDqtQlR8uFvdMTGwgJhgKVpjHs=
X-Proofpoint-GUID: l5esBQzyvrHV6oHQZdG_EQeHNxFqaDKu
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16e864 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=MNdBckXGTWS308DXL-MA:9
X-Proofpoint-ORIG-GUID: l5esBQzyvrHV6oHQZdG_EQeHNxFqaDKu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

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

