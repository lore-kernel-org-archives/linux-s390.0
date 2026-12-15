Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348432;
	b=Lxli0xycxCYa7dBeQXPUoc26QrepP2FWgIhJfaWnhYsER6eD2YGjD2WZ/jz2sye2qElN
	 JD2zKxYgl0ZLOxVNeaYIw4Zna+IN7CD1OZuhFscKz5am3IQ2BOH5umPQ+88zrRCRYqL6X
	 cwFFHun/CAXOAEyUs2fL4MJdhCeYN/RnmRqbo3lfw6IpW+0B/v9EqlQVFjhGiQUEOG+ZC
	 +NFR5M997drChUQx5aV5Jaxugwl5dts1+hUJmydtJCwJGN4GAIXLkYC5U9s8iDprdm60c
	 DxwA33CQAdsdPRe4o0SAeiYj/pThZQ8fXq+MYYcMf9P8JSLFWAvHcrt/xYCFQzcGdIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZqrEOP7KZWLVzY7wXbVfkZRwXCwSJrobkdwWur9n6b4=;
	b=XfqGq8O9TXuxAAz5s34l4ZYf5jLMRwVMeUo0vUW2+xTmNEZwXNJXRteF27Z8WOFFjeEn
	 CB5vRr+7MJwzhTkdd8q97TjHiz2IHQanYmaPJHJd8ewBT2NLJLFNyVYiZO1t3cIWK4zhS
	 7pZb1CkSU21R3ahLZ///Iq2ZjxI1kjw+mFYNhwi5XDrD68t3rpnP/E0Lt2srMVF7zD7hU
	 fIqDaPAhft7yxUU1zYcGZ8yx2nuPfNdcEppcO07/1pOrF8hLMAlZTFSFSNbVAwUZ7fAKC
	 ZTVivubfFZBX8L5O7TbfdelfR0LkzK6B7Cqdpzxd3l05Bz6Hq+GJ+SLTgdil8+dngjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K7XWn3az;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06BD606A321;
	Tue, 15 Dec 2026 15:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06BD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K7XWn3az
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0IsZ747336;
	Tue, 15 Dec 2026 15:27:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ZqrEOP7KZWLVzY7wX
	bVfkZRwXCwSJrobkdwWur9n6b4=; b=K7XWn3azHv6OL/nkga+JcNatHSLxwHzaE
	BAiEx8MnTZev6+i0uD9i7cT0sKHJkmwjtRS8MMwJ92Zb1lyd/UH0hEtsD4t/Ikg+
	lymIW9jq32xIeoxFH74RqujgxHb3orHLcWTZYkl89whYdhLMfdIsA4tcyllkYyNR
	rl4oa7drGgH5d6NrwNVugIw2N0IsgVtCcFcudWrbzz/31gVxyUFyfkwjyAPVzQfG
	MwwP5sQiF7fpfcjwFScZuZREptTv0OBBV0+/xAXiHv8DfhIUskO7OVk0NrWpAKhJ
	1sm3mabvfKCaRER2qE78kB/uUGCyCGmLxXEPQZuRZ3r3T3q156xkg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpmnts-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:02 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4JU22389123;
	Tue, 15 Dec 2026 15:27:01 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pt8wga-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:01 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFR06T24052422
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:27:00 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 87C7F58050;
	Tue, 15 Dec 2026 15:27:00 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C8F658054;
	Tue, 15 Dec 2026 15:26:59 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:26:59 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 03/10] KVM: s390: Fix race in handle_essa()
Date: Tue, 15 Dec 2026 16:21:42 +0100
Message-ID: <20261215152630.555303-4-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152630.555303-1-frankja@linux.ibm.com>
References: <20261215152630.555303-1-frankja@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b215c46 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=MNdBckXGTWS308DXL-MA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXwSppejxeYE3/
 tHccwZ9sK86FbmVPuRiJPnjLVhtLgFkuqwA/q/nECzOp07Y63anMwXVEcBxfz/2w66kElHzPxan
 we4HoufrUEtOVGbOgWpIn9HmjxOMZ4I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX1voCZauhgvfD
 YzQfBW+7porioUH8Epg/lRKb7W4I7p6kR4M8jwrnTaD9iLsGQWeeOCsYnP4Ox62H6rS/5FoPOpX
 CqyO2V4B/UrfOnlTx3eLXkgApbMntuSzSm7yHGPZAOAUy2qFqQTIJplsPyr0i4XdPKacSVFm/Uf
 I8f5JupTPQDHZSDpgSbwfo3b1sFiMakM7g+ND+eX0+wC4mvsBQf2uiVXfZHdt0bKRBd/VFGLpQc
 bEg8vfFdRUkck321HT+F62Nk52EM/iY74d7uXEeXOpHYYIfpToVkTdH1c+q3wtf8dNAeKwJkmvH
 ASEcmpIJhyiDKM0l4qkp9hVZBgOHwv+0pIPxXTOXOqIZ9W8pWU+rrtfWUfxV7RNzV7b9FURG8RP
 PPRlYt8cDE97E0fRCXyJjA+8nfxdiA==
X-Proofpoint-ORIG-GUID: -wRe28THBNp1y83qK2XwHLwJ0VUWKOLL
X-Proofpoint-GUID: -wRe28THBNp1y83qK2XwHLwJ0VUWKOLL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 bulkscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

The check for migration mode was performed without locks. This can
obviously lead to races.

Fix the races by checking for migration mode again after taking the
appropriate lock.

Fixes: 6cfd47f91f6a ("KVM: s390: Fix cmma dirty tracking")
Cc: stable@vger.kernel.org # depends on "KVM: s390: Small miscellaneous CMMA fixes"
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
[borntraeger@linux.ibm.com: remove unnecessary if]
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
---
 arch/s390/kvm/s390/priv.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/arch/s390/kvm/s390/priv.c b/arch/s390/kvm/s390/priv.c
index 4b590c09240c..8e3cf0d77384 100644
--- a/arch/s390/kvm/s390/priv.c
+++ b/arch/s390/kvm/s390/priv.c
@@ -1240,31 +1240,31 @@ static int handle_essa(struct kvm_vcpu *vcpu)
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
 		vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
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

