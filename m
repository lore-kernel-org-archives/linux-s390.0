Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663405;
	b=yeohIY5Rc9fyIYnNntoBkUeKzPy46mPsDJim/hL9Y4Z+rgrbLgNgZjzcIiuiuejNRlNb
	 Tr3Wbo7P4Qe8kMvNeWRyISeWaXwogg5d7zxUzUTn1afXGm40w5I6xm4+pQIzNwL2la0v5
	 t7auI8Yu4oNvZrYbjD/NnI+0QO804W4WYeIFZhWJ0ZZhZFbNZNtRSBvG+KuC9W/mutRfj
	 s3CloRBX7MBbxK6em5lgXSzAdLtkTiEL19wWkubG99Ud6mUtCh5Uo2+2absPmP9+tuEaH
	 Rff/j10nbCpRIsxCrG4RSkO8wV+jPJb1hA1ZpQ3LoSBFOy3rc3wr1q+Jzbls7x3eNjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zkFcyzXKALf1sLhKcxQJ1V9x6uuYVfT9OaRu2Ppb1qM=;
	b=23MKMU7vDt6x40o5Y+c77CmopzT2/2NNc0t+nIxj+Eb6kl+g5BmMUVCM0B7JmcGqxS8Q
	 m/ApPyLB8w7OEnAmnaXvGWr56H3XgiEbNSBgNLSxGyOZ7XWTQFjgnxNwdHIlGQHK1V00B
	 2dTMnqsmToC9bLHOPZ7VzSmdT1jE2kbPmAelgtIYz2ZUbS1N+XUQ1QLlkQ7MrjeWOFTHC
	 3F1Zw09EggKnhPiGAC1OF61WBeUrvNKzb7UorVoAsPZntzamHH3WTTsqIdQPku2BoVpEz
	 zYdZkIu7+Pyb+/B18lGiHxDLd+xylBDkm7Pup5Ndqyn5Gy6YwrJvKNuGDkKXPkoh84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OLdm16hD;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B2B606A32F;
	Mon,  7 Dec 2026 17:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B2B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OLdm16hD
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUiE81381108;
	Mon, 7 Dec 2026 17:10:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=zkFcyzXKALf1sLhKc
	xQJ1V9x6uuYVfT9OaRu2Ppb1qM=; b=OLdm16hDnyesA4o25s4h85n5jfSDeaJ6H
	s/gG+umOAQAOn3gW9rmfN0BynHXcYTLISoDq7zf02Cin1AMQ2WaP92pV7+nq99oZ
	jOYqJ+ddTsWIz4xxYK0B1kCezXymsB1ZzhD6+UgC2Js7Q4dCNf/ZGfX5YOrEKbu7
	Rtvd2yXeWiwp44AjJIK1vJz0Jtst5QQS5sk5l9OLmFnnSwU/Kntno3qn0CUSoo6l
	BhClwN/YwZxIMb2H2FNC5JtiPqXGuxxidwxsq1jqg46NBvoNq7AEbUcrv/axzvBX
	5zAF2wjhB5fwR6BPZNfNtOTaYmxY9AjCy/0NggIIsHnSx70TFJGfg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7f4xx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:10:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYInF1649552;
	Mon, 7 Dec 2026 17:10:01 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gwyqc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:10:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HA01E23397008
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:10:00 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4695358058;
	Mon,  7 Dec 2026 17:10:00 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5AB4858057;
	Mon,  7 Dec 2026 17:09:58 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:09:58 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v3 5/5] KVM: s390: Fix dat_split_crste()
Date: Mon,  7 Dec 2026 18:09:46 +0100
Message-ID: <20261207170946.56593-6-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX4txCnB07+wR0
 VIK/cFxamQFPvvQ+ItVHfwF2w4z91qdhWY5TqFsReuEc8zYkTre0fVy2dX+Hg0+f1vfLQo3JtR8
 CAtxn7Wzge4brI5dnSVvFbRVeKRpBvNOycaIJo1fUFWTpg2dbNsIWedHtwdnoqm+JS4pXAsZt+5
 OiTejG6KfnquYXSBQCZlC31j1LObvUY6E46n5I14i+eqFTjOK3/VC6AZTKFCl3pETQZ2f89vDlf
 rbuEhURSqVBGP3JR1MOvQaiDwFbRBn8QlXnAtiz1j2Lif+Rxb6iBuoiVXCAdIvSUVosR3BU+MKx
 5L6D54gNvZxlp/+UMCIIOaI0/PwGyaqzN5u0NrrOXsslBDr5gQtYqMqrXd0UWl02BkhO1qAGb3l
 o2M/3txod8XZBVKt3PbbBPwdwwuitVphQQ4c1OphUMyBKNbt12RzbTzxM+gS93scaPAziWxPVgx
 9hxpF8337nhoYdSUA+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXzmRSwHbYSrob
 xAC7QTLk3nI0QJQqCDPqcdjotInTILqAhifP4Jx9FgslTKGiBqy7YgBi1Umk4ik5HoJvZYVlZX0
 lMAOolhgObvyrpXzBb4ppjMTKYEyDF8=
X-Proofpoint-GUID: FAT6T03M_GvRRFvBIaqvxkL-SBcQvPWu
X-Proofpoint-ORIG-GUID: FAT6T03M_GvRRFvBIaqvxkL-SBcQvPWu
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16e86a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=vrwSpWrq_QCKnBXoLO4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

A large region-3 entry (pud) might have stray bits where the segment
index is located, which is not a problem by itself, since hardware
ignores them.

The problem arises in dat_split_crste(), which assumes that there are
no stray bits. The stray bits were not cleared and could have ended up
overlapping the actual segment index of the split table.

Fix by clearing the segment index in dat_split_crste().

Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/dat.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index aee22867309c..02bc874d004f 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -302,6 +302,7 @@ static int dat_split_crste(struct kvm_s390_mmu_cache *mc, union crste *crstep,
 		init = old;
 		init.h.tt--;
 		if (old.h.fc) {
+			init.val &= ~_SEGMENT_INDEX;
 			for (i = 0; i < _CRST_ENTRIES; i++)
 				table->crstes[i].val = init.val | i * HPAGE_SIZE;
 		} else {
-- 
2.56.1

