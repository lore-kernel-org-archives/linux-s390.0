Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288591;
	b=hYBWb+qyBPmGi8r3VQwDhKNcIcRnyoertIvgwJjMOKRiaCMBcKxZECo+Uu5VHY0TYDUQ
	 efS8VietoDpRwQuMcskYQ+s9Klz3XSRjDXRlc3s/B6JvB1ayamJqumikaQrzLce8wN3yp
	 n70i197kzgb5Gjs2L5TlMNZSrun8h9zbycB/0QPU/ZkGzTxBejLb77oqFPAwP1ouyZwo9
	 NzVZQazGdzudQycL5HVeoxN7cyqSCMOZBdTwFgnQSx16NO/DPFrtYdwoRQLH9w+AfL416
	 lyTvM6LV5qEAPsWbG5tYD81Fx7pbZ0fadKyvkB8qCUSLAjoi2/8uSsMq2KnFp355pwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ll3lv66bN2UhN8oJx8S0J4Py4PLiHXGDAGEh+31kUis=;
	b=rDedKWwOZ1tdjxeVYAx+1rvgz9SMjScP31FHi04SPks6gfrL9Ew9XwC9TBwlx/AzY7Rt
	 BY2/KHuytCyS6PS6jHEakbXKj6BO07nplb8Slv1Ad8EC3vwV6GMErM9WjD97QvHhILY8m
	 4DK/QPBHbLCn5K+ZJlGwsftJtSfh2Qs4M8dYH7Nh7MO2YtlaJcRucisshCOzH81sDeo58
	 j45upz25qA18EKny3zP49pLafb/AjgVTQJNVHedjrr6iBHOY4fJCLdw9jGfLV5N2PxyX4
	 EwOVlcmIj5j2hq7tns8V5O3eyeT4WJSt/Z1U6YffBzgP/Hn6xj/SvMx5gjAvw0U01fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cBRMXDbL;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB9B606A338;
	Thu,  3 Dec 2026 09:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB9B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cBRMXDbL
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B374g272699759;
	Thu, 3 Dec 2026 09:03:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=Ll3lv66bN2UhN8oJx8S0J4Py4PLi
	HXGDAGEh+31kUis=; b=cBRMXDbLVu6GL+C7hopyUMZitnI+SGIP0yI+jvgi1P2P
	q8b8t6h9yo619hSUW+9DnElNQoS+6sxKoUfR1ksbT9Fq6xVDwmkt4gkrMTsySji9
	QyphbGus16KGoeFv/k+0aHpU5/sPdSxKCKSXNM8NEgE4RbF6gupt6C/6g5i4hnTl
	x9t0CHAe+JraPBvHFPZ+R5k5sjGmYgijReDV8gg9Ix3EJoYKX/fsLBaYlCzXSxW0
	bFlh1LE5Us5A10ihYJtGIZS8Lr2QOP3DIr6b1ZSDO41RCQpSzzW7+QILCsTK05TQ
	Ya5pQwuNj7txHAEvvqiI8OVSaW+TDjm6x3mPShCzzw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uv2jq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:03:07 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36nM0f3197716;
	Thu, 3 Dec 2026 09:03:06 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq7pfj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:03:06 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B39322251773870
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 09:03:02 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 888922004B;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 561C42004D;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.68.30.136])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
From: Timo Keller <tkeller@linux.ibm.com>
Subject: [PATCH 0/2] s390/uvdevice: Fix typos
Date: Thu, 03 Dec 2026 10:02:41 +0100
Message-Id: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3JQQqAIBAF0KsMf50warTwKtEicqzZWChJIN096
 G1fR5WiUhGoo0jTqmdGIDsQtmPNuxiNCATHbrKOvbmbSfpINSPbLUXPya+MgXAV+QOB5uV9P9o
 1BxdaAAAA
X-Change-ID: 20261203-uv-fixes-401cfd30f3a0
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b11304b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=IDVHDwD9yyb78qnRNVoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ngHQas3Cv310nyxPkg85J3qXxQ4sjB1u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX413Mr2v7vhtk
 GyFSK4kme3FBHlW3iFTDW31DNGh6mQfjCvDqPo+8NmVfAHTqrsiGcsTDL0oJerriyKEwICxLhOq
 hmmizZQnxoyP7Iox4GwVSn9XgaPk/vQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX4OI9kRjjVrzS
 3UzWnB7hxiVgNlFyKuHa0WaB8b4GngB/sr8EQekUAIfvkPA4w3xwXrhz3VY3+gRZ8jhNbqwWyoI
 XH2GBuoC+Nqtqn0Dsvz2hYRGfztpGXxpR4keZ0ryYNd3+z9zJ/HCD9v/SbGC5xIcXR6nt+YvxO6
 /nCEJdpRE3s+xs1rGThND2SyqKsDMSLl5ONhqORbQ5EmEcSaPIVFAdXWQz63SKbn1LZmdrVlLjV
 5jgOko7k2qSqGlu/bZV8oO+2YeKn2lMJ2WE7vf5XSrIAPyvrjIvK/byuWRTtk0EOrxxziHGWNE9
 0IuNPcSDs4Plp1KpkSzi8tZJf/jhF8LXqh2oV4XqElE/VNCzmM3Ixpcyk9woMjBoKIIiWzk+CTb
 KeVXmkbfTQfyznYJ2dpnWHbabnyAX7PQkEheZTNJZrgdw00mmJNtl4Gy+wW9ToE0GtRam8h6Awe
 j1aXAnbgZN0hQ2f1QUg==
X-Proofpoint-ORIG-GUID: ngHQas3Cv310nyxPkg85J3qXxQ4sjB1u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1011 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030034

UVIO_SUPP_UDEV_INFO referred to UVIO_IOCTL_UDEV_INFO_NR, which does not
exist. Rename it to the existing UVIO_IOCTL_UVDEV_INFO_NR.

UVIO_IOCTL_RETR_SECRET_NR wrongly referred to BIT_UVC_CMD_RETR_ATTEST.
Rename it to BIT_UVC_CMD_RETR_SECRET.

Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
---
Timo Keller (2):
      s390/uvdevice: Fix UVC bit for retrieve secret ioctl
      s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition

 arch/s390/include/uapi/asm/uvdevice.h | 2 +-
 drivers/s390/char/uvdevice.c          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261203-uv-fixes-401cfd30f3a0

Best regards,
-- 
Timo Keller <tkeller@linux.ibm.com>

