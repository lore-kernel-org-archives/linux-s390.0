Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348429;
	b=ff333la4YXuWsHyjNveUG36ZHTtWQKbMN/Kf2I2DcUQ5J/Tl+7WeTVYZbN59qa0aT6b6
	 kit8vtXslpwArI8Eu1rPFjoqVLkaaComE1GiyTVXe24krJX5EdqYTC7oD2usN1LRwoOEJ
	 bI3ImEX9UMeE+9MwyoOh8BZ4HwfpoDzayVgR3UP6XPhh3Ak6yvyl8Q+Cg8zJ/OH8y7J6G
	 sFqshpsizf3puIYLgJOzhPpo4D5X4fUIWPH2i5ICeMvjyHW1Qk1WRLL/wX+V0eeWMj8bf
	 c8JOONjWewdJ0eQKQFuxM/mRbypTYLEeDe8WnNZ59AOy/y7i0f1+LZn6j93IL7ZFrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+FRSuRMAH0+UJevpmJaqC5ed13H2q1eyDynBUjjR6Eg=;
	b=4b/QMBtKyAzmwHIm53SqOXvF4eohnVx/djajk5hXYCXT8upjFKoN2EMZTlrt0amR7Fkn
	 LtBgcZDCJKvd+R5W4jxeoInMHAF3Q6vETN4zj3CTHbtXYmSdupxiPHzEA3jWux9xm+3qg
	 YRUDi2Ud1oFky1K3QPE2mr1YPbBLDwWexyGado4kRV/7rra9+Ty0x4a3/bV7jqTfsH4xN
	 9oyfjDrfptnKNYYHn7bO7zglSHuwK1SkWdpqgaO+2WM9sR1o4ruY7LobMbpaU6ocwJrqT
	 BQ8A4ndWiXm2ols1qIHhUoLT/ibxF9gB+5JoPhMDvdaNHSkXfMRiwZ2vXE3jjvpDQTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b0zqPFQ3;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E3F606A31D;
	Tue, 15 Dec 2026 15:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b0zqPFQ3
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0h2f607881;
	Tue, 15 Dec 2026 15:27:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=+FRSuRMAH0+UJevpm
	JaqC5ed13H2q1eyDynBUjjR6Eg=; b=b0zqPFQ3CZJvpncmPB7ybZeP3yqcq68Hb
	qLL0SVrYeuu90bLq2C3wr3se8r+F9gB/zG6VkpZTZAionmX4cMTdPVTIdLFV5ch7
	upc7rBN2GhYz0kA0tACTZxmoB3HuwO3UYMj1nunNiPrOKX2lz4v5BbpFUYw1RWos
	Yjjbjo1D/ugpZoSZWng3CTJIGUb4wAjxN7/YxwePhfdDGTzfO74VK8Sl3Zs3lFok
	8Vxv7R3FA8g2m9D1e1rXHBG7yfSWcY30dAaiil2wnlKRnKreo1DGYrlJzyLp0nRw
	9FI6IG7ihYa4SSmRuxgnM/Rp64kU8si11Ql7AbNT0qA0NenhObXqQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbfjay-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4QBt1379109;
	Tue, 15 Dec 2026 15:27:03 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghtnt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:03 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFR1YN19595846
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:27:01 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AD7E058054;
	Tue, 15 Dec 2026 15:27:01 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B560C58045;
	Tue, 15 Dec 2026 15:27:00 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:27:00 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 04/10] KVM: s390: Fix race in _do_shadow_crste()
Date: Tue, 15 Dec 2026 16:21:43 +0100
Message-ID: <20261215152630.555303-5-frankja@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: SR_CoqiwBr9WEg0tCSiAvDs1-3BPHvRp
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b215c47 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=s9Kynd8IFcQ5sGu6SdYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX3yNUfMAPsGGT
 iMPMAppEzQUXnu7zDhxJNbiDWHvZc+3WRSyROhN4/MWI0bWoZ0PkyBzXuTr46sQcFb/DzC/Fb4B
 qaSgSEJoMdqjcgOubIzkL8cACkIUQi6FHDXpxdFB5EVAg0NbynejTmVDicWYMwYfl1nTnX/Vrvp
 XGmqhJyixxPU+RiB0P9UJcJY+qsA2AkPZZGx0sG2O3N4CiYPcSTWiyaqeVbwm50ICnLig2CyQTD
 MlNb36lGH90+YxsQRhp6xZa7EEHDDRB5LTOvZJ+4z7RzxhU1jGtOHjE2Drgo1LcJntIk1LOb5pH
 rgVmUb1a82OWCF0AZ0n/dwzIiBuZS/zk6RU9ouVn0/lQ9gmgQ9xsuJVj05V4dQEqJ1DJm9B2ih6
 FncFdLC/+XdjKdGhbJwRyaGlfbTzCBn6Qi/heBrms6JOrrqOBgrVGYAIUBIhFSjoo1cvcVUdXSL
 7Um6bWnAJYqLB7Uwghg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX2Y5nTkU53YLx
 bk9K9Mr8j6ybf3L1J7/98bM4duPxzKG1qT4/B4qbwQtsl9D6VEKJGvXiS85flygjHjc0CXGIB4p
 u/I/+V4h3SFW3f6QNz+o6AbXFCImHiQ=
X-Proofpoint-GUID: SR_CoqiwBr9WEg0tCSiAvDs1-3BPHvRp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

The compare-and-swap loop in _do_shadow_crste() does not check whether
the large page being shadowed is still large. This can lead to a stale
entry being installed in the host gmap.

Fix by checking if the entry is large, return -EAGAIN otherwise.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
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

