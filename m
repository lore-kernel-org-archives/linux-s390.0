Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288592;
	b=A0gg9nXxg/cwFOEOi/I++cQ3UYPqjGkyG2V0W0+BhLiWn8hlALjKdC3ivUjY0kcSlMVO
	 KhFj/gCSY2q4vNo+3OCBMcF41clfugIH1uAOd9cEX+N6LVTtHAiyjQUa5NViavZ8JmCeH
	 mA0OmW7ePcY2QZhIshVcBokyNUB7FeKSH9H+HrypHztB6WN1mqJXUx44dUnx5xxITdXOZ
	 1+eskOmE1KlDcXnIrWJjbKXorKh0hSXjRwzARuVcpm34UZz1Zu+mqHhYD68F/irGXrxLt
	 OyPvKhkvcKiiBybt5pWl7x+sakxz8GyDW1GRFHJ31Df3PnCBDI8iNkgWaeR+n28cAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CbQB0SyTrlxnMAFBIizsuojnzhFgWsH8fl28IP7blq4=;
	b=AzAzJ7az3tHBBWfjmRojibSCIJimiV5PCaKyzlC7pkiktk1BKd0TsR06XweUYKP2fWR8
	 Dw2My9KXE1wJmATzYKBcnyiNX89rc9yZCHa7FVOlBGMPV7ueqAtjndN9C5ZiQhJlMdPhP
	 0ehGTt632S0MqvxL1bjB7XGbmehdZgcvzI1pQG71S70upzBupShl+rVttIZKn3oQ/nbeo
	 p19LPd5nU+782fyu/zX8tI2SfHaf493M78uddqldNP1wPcfAA5uy548MZfavsuxXfax/b
	 +FJufU+Z6HxGwX28JYa1pMBGb6r+BLzmuu//nZpmLEx+O7Th0rLkWs8U3q/v7oUq0Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ptMLsLDz;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFD5606A69B;
	Thu,  3 Dec 2026 09:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFD5606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ptMLsLDz
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374bQn2738922;
	Thu, 3 Dec 2026 09:03:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=CbQB0S
	yTrlxnMAFBIizsuojnzhFgWsH8fl28IP7blq4=; b=ptMLsLDzImktJ+F7f/6FI/
	RI76spQUd+phGDlNYftsu4iu0+wA/zXJx4228SoaeJETInHUejZHNscnDXtMRpO9
	LLEnAjvaYFPMERe+0etvmNusOj7LBVaGqE21jtMW7OJNLx2K4N4gRz6TGFVsWGkG
	M+xM2AWR0AMPeQSYDB0aq1tw7kwe7v2TmLxjCu8wVsJuVMpQapWeXb3icztScgt+
	4ZeZZDDpjMppOMF9AhvSTuZgJ2Dib/UbbvvrIQ1RMziqyyhuIIYgp4ja9VDzxX2U
	nRhUKg8KWKW7C9yQUfxHj9Tt/6VqJuANovpr0zhzRPNFPgv/HA4UR2ZZX0sKaELQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp662a6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:03:07 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B38qRgi190915;
	Thu, 3 Dec 2026 09:03:06 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1g1ak-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:03:06 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3933Tc45220318
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 09:03:03 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F2FC12004B;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C23C32004D;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.68.30.136])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
From: Timo Keller <tkeller@linux.ibm.com>
Date: Thu, 03 Dec 2026 10:02:43 +0100
Subject: [PATCH 2/2] s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-uv-fixes-v1-2-3c605396591e@linux.ibm.com>
References: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
In-Reply-To: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Christoph Schlameuss <schlameuss@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        Timo Keller <tkeller@linux.ibm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: vyXJauvfVQJshjpKldXwjQx8dqrATF34
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX06+r6P79dp1T
 xxHfD/8amFbOawG7B1B57gzqQ06echpqafeW+RZDHKtYXV+YJD2WDJwq/Cb+bNSvSEPLOvPIM9M
 dBpt36gO/fAyLoh30dRqwF8Xo89vWus=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX6ZUr7/WK2GjQ
 6MYnRYBbSmNzz9Kr6VD0quQ+kyTVPtz6ndU/M0BKqqGr5G25JpAGQzs31/+nUoYtQ+wE+i4K0sW
 b+GMKK+U8HZ7V+57tr9aihf2DeGX1LkvKnvDXBqX4EHNeXEhnkP4dxlones/02U/CxwOQNcQC+0
 gZNX3XVVoDRPI1gopSsUfl+2k8krwjSfNHVRRW92uGc9WYqCDSJkpxliNUQiFPeD74oDWFWzBvL
 J/AfFE6wBQH74ZB2ZZeA6fGB3oB81iJ6ZcPklKMRy81ke8ugY/EgR1j7FTaaj6tvwxZDub7+yvE
 iaMh8SQz+g7IVdRo0FLBU+3ZeKzYR2JZtONfypMjaQVWQh16Gy4mjiF8sXs9KpjEddxgyzil3Gw
 p385SxO0+BL1nfTWwgL6gWKA9fnbIog5/fZQKJnnBWBiFUXQjhxQ4ekz83wj8Hp1tPCUbQpnKl3
 +NUN+XNclQHTBIoe/aQ==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b11304b cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=TQAtvpFcW2UqlAi4zJgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: vyXJauvfVQJshjpKldXwjQx8dqrATF34
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030034

UVIO_SUPP_UDEV_INFO refers to UVIO_IOCTL_UDEV_INFO_NR, which does not
exist. The enum value is named UVIO_IOCTL_UVDEV_INFO_NR. The macro is
not used in the kernel, so the typo went unnoticed, but any userspace
using it fails to compile.

Use the correct enum value.

Fixes: ea9d97163523 ("s390/uvdevice: Add info IOCTL")
Cc: <stable@vger.kernel.org> # 6.5+
Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
---
 arch/s390/include/uapi/asm/uvdevice.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/include/uapi/asm/uvdevice.h b/arch/s390/include/uapi/asm/uvdevice.h
index 4947f26ad9fb..d3cf0aa9fef9 100644
--- a/arch/s390/include/uapi/asm/uvdevice.h
+++ b/arch/s390/include/uapi/asm/uvdevice.h
@@ -96,7 +96,7 @@ enum UVIO_IOCTL_NR {
 #define UVIO_IOCTL_RETR_SECRET		UVIO_IOCTL(UVIO_IOCTL_RETR_SECRET_NR)
 
 #define UVIO_SUPP_CALL(nr)		(1ULL << (nr))
-#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UDEV_INFO_NR)
+#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UVDEV_INFO_NR)
 #define UVIO_SUPP_ATT			UVIO_SUPP_CALL(UVIO_IOCTL_ATT_NR)
 #define UVIO_SUPP_ADD_SECRET		UVIO_SUPP_CALL(UVIO_IOCTL_ADD_SECRET_NR)
 #define UVIO_SUPP_LIST_SECRETS		UVIO_SUPP_CALL(UVIO_IOCTL_LIST_SECRETS_NR)

-- 
2.56.1

