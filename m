Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237443;
	b=lLpBbFdrlu+FKkIfd2c50vPzIMIubfzYk+GkgJBSFMcehMGH7txvBLoEB2YfIH3CrSHM
	 YXNxcPnxdSPaSUgb6FadY+FozDoD4OdqbC0f1QNmCaXGhSpNByB4xfeOurEyZ173EOguV
	 j2VcssgBLg6sNplIA9eUMNFSl1oWWjLDCCkIk34wBEIn1cWlF9LMMt+06d0J/0Fuf25i7
	 Kvbj2QgFhWj+RF5S9jiSpJJR5BB5sZtLH8GWqc8/YdlK/cIJF/Y738fHSXfxhWyHlN9y3
	 1APsTP1O1OQIECJXfzWsAFloU4tqrNSuYI9xeOZcPjfnfOSQk9Sssjw5umwWGuUGStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v5ME7dhVlMnVvYOVNdtBxdxbFZgsm4PbczX3UKkRHyE=;
	b=s6oNKFDq/eKEZSL/MS+HQxLOmSm0Rtdcz9c3fO/MzgNuibOmmEXc/STF28UpS+f3rzNz
	 2aq3eEeYRIT4VmeDCSkw99ZGzNiMz6AWX0kVvcBRY4FSPNQmI26VRO3InkFWTPPYS01y1
	 4zLzDN/Ktg2TltUtjlSd0sEz4cW07AU2JFOw/oJY2H+Ppq4FrOY+vsHwtUt59YE+zDK5i
	 6N0c+mIBsYyyXQoMvM1APIw4TA75NC7jAHRDFuKl5q3grdpyrPS+2JWW//2O27uVrs+1Y
	 pbcGadYY0scOJgdM5+m1wA+GOAdmaHUeQCmBlpBU5tILVuMXd+mMh01cLlsMt6lMSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QkGmxeUc;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCE9606A32C;
	Wed,  2 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BCE9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QkGmxeUc
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I5GNJ4114835;
	Wed, 2 Dec 2026 18:50:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=v5ME7dhVlMnVvYOVN
	dtBxdxbFZgsm4PbczX3UKkRHyE=; b=QkGmxeUcImePASBF5pFkt2fxCXoWsBwwP
	T5BaHiycDLer95dPXEfWdAJRit/8L104jtL5IOlxJAdvXWvH8zRFFWl3qNxfd3g5
	wKd35AJbPHy2XHXxFV9Fy9Q9hpDXGGtq1Fvyu0NMLPG9sFSm/xRF9kMTYnu3qQvy
	vlvUfWqt/ozRXQAmeWnrEwj8yA10cmnr8INYvnyCGQP69c61t5JfS5Y6GEXiMdFc
	U4iYIJnU0G/EnT9uOQ8JYgr1hmXHVkAdXXEQlcCm2vk2mnxBDF8VrYOnZyW3AQ7o
	KAYOLotDFnQST3T+Ui8fhWsyu+Az7/xm2EEgRX2K2WKwLyc/uFlzA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchu97k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:27 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7Qv5416946;
	Wed, 2 Dec 2026 18:50:27 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv4sfs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:26 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoNkY40501590
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:23 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 07EB020040;
	Wed,  2 Dec 2026 18:50:23 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D0A1820043;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:22 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 11/12] KVM: s390: vsie: Fix improper shadowing of non-present host ptes
Date: Wed,  2 Dec 2026 19:50:19 +0100
Message-ID: <20261202185020.241132-12-imbrenda@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXwLeH2nyVllak
 eM0VglKRFALJ/9IuTxLtmVhJ9Bk/fSgZq5oM7MgvQbaZ8KcKg5WYTpTwPvQxeV5oubbWBC0uDxh
 KCqsDicJwRFpsNuSuXJa2d6IhyLmxFLoW/I5Jdc6mzr8umEJLjJNXq/L/1LEtQJk5EJOKqcvmxG
 T41mNQzm+rXHRdgTCgQ+rwHDa0ydgq4oPMqHuhaAhYOexjXvVKNz5rArbAiHunm7iocqjKk6FRf
 GBggspv2gA4aWH2dRAymlC1BUoJPMkjUO3QE5ANrMNYVQ2RWDqAb9yTxgw8tAsL8Q1nrCgDjNNk
 rjCQlbK3Dq9MvvpBB6ulXDWDKVZ335d9b2l0WgkMjNTUOY61uExIEOVypjBf2yCK7+T+OVRxaah
 Wpni7yH927e1mIZDieDp2N98Lojz6K58j4SCcbm6DyL6xJimNnQTvuaz/f/EwUX71dS0NfSZAiF
 zF6/19ec8DbcROMFfNQ==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b106873 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=z8gcGgh87O6MxCmE1DIA:9
X-Proofpoint-ORIG-GUID: xTbGpzqD9KMV32a21WllT5OFGbhMs2Bq
X-Proofpoint-GUID: xTbGpzqD9KMV32a21WllT5OFGbhMs2Bq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXwzHL3qZ9fOme
 0J/G+2Fw5a5gctx7VT7xfiDyT2QCo6y15ZCT/4umeeTrkYdWqE6QobFgRue4uOOAsSZxsedI2WW
 tObdgpxUGspZZs4ROd/9wOaZGJ8PIr0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

If a host pte that is being shadowed was empty in the old mapping, the
new mapping might end up not write-protected, even if it should have
been, because empty ptes do not have the p bit set.

Fix by only and-ing the old host p bit if the old entry was present.

Fixes: fd7bc612cf27 ("KVM: s390: vsie: Fix nested guest memory shadowing")
Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/gaccess.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/s390/gaccess.c b/arch/s390/kvm/s390/gaccess.c
index 2d27dcb68002..158af3415e2d 100644
--- a/arch/s390/kvm/s390/gaccess.c
+++ b/arch/s390/kvm/s390/gaccess.c
@@ -1434,7 +1434,8 @@ static int _do_shadow_pte(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_t
 	newpte = _pte(f->pfn, f->writable, !p, ptep_h->s.s);
 	newpte.s.d |= ptep_h->s.d;
 	newpte.s.sd |= ptep_h->s.sd;
-	newpte.h.p &= ptep_h->h.p;
+	if (ptep_h->s.pr)
+		newpte.h.p &= ptep_h->h.p;
 	if (!newpte.h.p && !f->writable) {
 		rc = -EOPNOTSUPP;
 	} else {
-- 
2.56.1

