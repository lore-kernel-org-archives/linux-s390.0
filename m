Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644767;
	b=h92PFm0rTT09H2K4wDgB/gAGKQzZ5Nhyb2o8haHbQFwu8dh+Rsnpm/g8et2exQFOsqT1
	 gp9gy+/zrk/Bw9KN4cAchAu2W3WNVEtYg6hQlWgUhAZEYp44rqg2bQ/8Tpy6nhrXxeVN4
	 I4lsnvfxHbPAR7PLiIuBgKAaNVzP22T4NoxBkC0BSmfx0eRT3NdCm+rOE74h0RneSA1Hv
	 5FzZh7RmFtxoFOVYHToExfWMF2i4oEIUeQ061//nfWTPA26vWCX8D4VSPzcEttkA1SH6p
	 j3glHia4zDA0lhbHjUC8Fzx+arKiQ6G3SIOdpCZZJmywtFWimKZ+DuNkriAd2qXurbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4an4tsO3NR/HzQ1LYpWNTruuxpTZ9RUs/Mi8zho0hq0=;
	b=JghEYLp+SvNP9FIAjLkl0NEMyxqevodOWfL8gL+Z5GvUS7M1p2PUnhobJROccXmdfPDA
	 5WGX0uqdQM3OAwLMwrkNtVLRpF1G6oXouT5JgurNIvGaUmQ2qdFPQZSRACpQiZ4ToC4vd
	 bhvKaRPduR8J5Qdo2Ey2IcDVybSp8bs9vUj2HB4azSJJkeE0NLI2dcCGJwqEy6TgM1M7b
	 FJjwOU5m+tAD0Vq1SL+aq/LEgbjar1kSrbqRlpbyryVx1X3F/6EnzENAQlDXtypEeUSeh
	 HwaJYpazgrP2topa6EQ/QZ+dFFSsufO2qOj1jAOgIWqZplKowU8f6M7/zyX30hiIiFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EDi8wcxc;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2048B606C671;
	Mon,  7 Dec 2026 11:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2048B606C671
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EDi8wcxc
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUJWM1898625;
	Mon, 7 Dec 2026 11:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=4an4tsO3NR/HzQ1LY
	pWNTruuxpTZ9RUs/Mi8zho0hq0=; b=EDi8wcxcgADiXpC9ROTfxvf5Azz4u26de
	r2zoyLXJ3AqEV/VY/gMgKjtMsNN3OpJaXlXeN3HHk/NNHfZQ1GUXQQMd9ACOccZO
	1eMgYzTMhQlwc/NIR1nM9fJEjgDmPfS+aHItAo+c+8yWcBNj5Pol29QvHVCVl0B6
	nspO+1N62VPZpVh6NJhYhhTr4ixh50y2HhYlOPTZH9oIX9+MOzZsDHXyxqPJ5qZc
	jxMAW/ywkYry+2EhdenXck44AnbK9h7GEOcMGt+xU3ESDdfvPXxki5tHDpiZY4si
	JgNSeZU/9hcm8De2/uUp0Z/o9R/cgUIlbfdtj9TLogKa+sybP72ZQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c8j10-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:22 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYDZt2278212;
	Mon, 7 Dec 2026 11:59:21 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpn3bj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:59:21 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7BxKLm22938328
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:59:20 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 292A558060;
	Mon,  7 Dec 2026 11:59:20 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5B4FC5805A;
	Mon,  7 Dec 2026 11:59:18 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 11:59:18 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: [PATCH v2 3/5] KVM: s390: Fix race in _do_shadow_crste()
Date: Mon,  7 Dec 2026 12:59:09 +0100
Message-ID: <20261207115911.155224-4-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b169f9a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=s9Kynd8IFcQ5sGu6SdYA:9
X-Proofpoint-ORIG-GUID: u5-wxDQ6pab08kfyAZljo4xfS0JamFP6
X-Proofpoint-GUID: u5-wxDQ6pab08kfyAZljo4xfS0JamFP6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX0bjSnq9oaMdZ
 h/OS4DbI3N6bWQK7JG3NxDy4UNkKz/U62w7LDthGfGY086kECYaJAP+H0ySRNmM9pJIa/K3l5Lj
 MMs8ChoZ+OrWpkDhD5s4aOzNlKfw8x8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX7HPebCNBr0Qt
 XaXOXxHBIggXMOGrDPQZNCPeR/Yga+Oiq/yV/rZZOt3HNZlui/O/jm/Mmc2qgSNSds/1nXsCoKH
 a6bJZm8Zy+v2sYrd+XQmJqrb/f7d1y8BHiA5nLP0WN5NjwdmwxrTP0i2LDDQ7uJ8wEuqMjVYZ0N
 nP/3wDlcS04yWwPdhAMWHxnVuOGlKVK32t7w1qkpKiF8xSx3+xwLs8i3IVLwKwhUFwFUNz3h7Ph
 3rQNNfNZzzI6zRyO2LU0KulZSkpt+f1zGaykvH7DELY0/xSJhiNgkVm6L5gvq9ymRgPIX+pLws6
 1G7D+8YS5TAlvX2qPjAV5FaSUestWjIrxgOwq5yb2KpJgylVVUllKJJG2ggr4T+lPTxggXcSa+m
 du52SCxY7cJ9oE7sbsKPefX103Ct+5dVCxoqoEKbCoz0SfumzfSPrb+t/U8N1qB/4w5lE8LWbH7
 9yds/GovCRb4++LHbhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070035

The compare-and-swap loop in _do_shadow_crste() does not check whether
the large page being shadowed is still large. This can lead to a stale
entry being installed in the host gmap.

Fix by checking if the entry is large, return -EAGAIN otherwise.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/s390/gaccess.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/kvm/s390/gaccess.c b/arch/s390/kvm/s390/gaccess.c
index 158af3415e2d..505390a80786 100644
--- a/arch/s390/kvm/s390/gaccess.c
+++ b/arch/s390/kvm/s390/gaccess.c
@@ -1481,6 +1481,8 @@ static int _do_shadow_crste(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_
 		if (sg->invalidated)
 			return -EAGAIN;
 		oldcrste = READ_ONCE(*host);
+		if (!crste_leaf(oldcrste))
+			return -EAGAIN;
 		newcrste = _crste_fc1(f->pfn, oldcrste.h.tt, f->writable, !p);
 		newcrste.s.fc1.d |= oldcrste.s.fc1.d;
 		newcrste.s.fc1.sd |= oldcrste.s.fc1.sd;
-- 
2.56.1

