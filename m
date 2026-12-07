Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633651;
	b=XxbrGTdW2sDT7ZJTxSl0iySjQqHEYm1AwW07OwvO2a21HcFLSVYBY/eNnVUG7GqfSI46
	 /qF28bxfawULrWgJrYYPnNYrA4xn/GKWWNFZv1vhdBQ/eCRQoVdxULy6uDJdrGLrCX9mt
	 McbcFGeXMYceBJtt68i48MOS8bXrB4PS7mANbzMEG2xavGSX2qJT2NVNRt9chnPUZIfJg
	 KQIMTECtfAe4pmYB2u3Djij57WAvYOuduCopKoRunqe9BgSAhLNk1+wLg8Q4rFFYPtX67
	 X45ij9JAKpdT+8fdJWKbIdbzoV8diUj486ICDduxQ/lWo/VvSCXud4De6tWGcQiFHpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+SdkQk4wwOCpq/iqsxkkuiLAKgKvW5aAOrrzOmozmMY=;
	b=oCRKkxT3zP89eSmzPrpuYB4sCqkYKmJvZJ0439rSZaEeEd8nxqXpAK//FKOVPy8CIGxX
	 55fBskxNvIp7/0iM2ejNYbOndXryad/3X1J5E4kn1ZrBZ30KFA49Gt47cXyPVBaDCHebm
	 jGvu4DOGaVODtXKFV3tpgRADkvfFUmj+74YnyF+WE+sBgupDTnF7of59fAS1YZXERovl5
	 BBn4u+oBN2/SR1cJVHtweYlQMWsvZ8ilutkQ36Vcv6AB0zf33cYBDoTcQAWLNsESe8Tnn
	 2Fud5bkIwkil1s/MGyH/n12uILFd9p7M8TjN7B6OZW1AfieFUb/0xmi4wQQhXZSSXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Af0TFaLR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F642606A321;
	Mon,  7 Dec 2026 08:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F642606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Af0TFaLR
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770Cqu1474406;
	Mon, 7 Dec 2026 08:54:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=+SdkQk4wwOCpq/iqsxkkuiLAKgKvW5
	aAOrrzOmozmMY=; b=Af0TFaLRfjn6xdFJZX5NxACvkk/CGQaidOgtft8xIM4pF1
	rGD6+7YdVL7qLREEMV2mxesK7KnFGUT/tMxWqnYRVZ0L8NOn/nh0s0G6+jDYApVS
	W8wLymYAig2F7eR2yX9RMUzObpq0dNniZAO/PHdg7w7jUPEiBk5SAP0tSlMFHS3r
	ow5bGeGlOhH5W1CKEq6D0mXA+urmiwZzajsSvuCAvIjiWuTWsM4TRMofruGExpmn
	kaFhj39tcyZxuIV1d17O4Yn1lViHMULWzCzQj/RDK87rEnMvz/QxtD4sPc0arMWJ
	1RUxlW6dS9X7aZ9JtSWQGgVihhd4ffv/yPoZnqWA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c7y4k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:54:06 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nEGf3554264;
	Mon, 7 Dec 2026 08:54:06 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk4dd0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:54:06 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B78s46963701332
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 08:54:04 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C1EBF5805B;
	Mon,  7 Dec 2026 08:54:04 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C23A858061;
	Mon,  7 Dec 2026 08:54:00 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.45.12])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 08:54:00 +0000 (GMT)
Date: Mon, 7 Dec 2026 09:53:55 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Omar Elghoul <oelghoul@linux.ibm.com>, Alex Williamson <alex@shazbot.org>
Cc: Alex Williamson <alex@shazbot.org>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org, hca@linux.ibm.com,
        gor@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
        schnelle@linux.ibm.com, mjrosato@linux.ibm.com, alifm@linux.ibm.com,
        farman@linux.ibm.com, gbayer@linux.ibm.com, pasic@linux.ibm.com,
        frankja@linux.ibm.com, imbrenda@linux.ibm.com
Subject: Re: [PATCH v13 0/5] vfio-pci/zdev: Improved zPCI Function
 Measurement Support
Message-ID: <46664fb9-aa14-4270-ae01-4433943f178d-agordeev@linux.ibm.com>
References: <20261111162758.9792-1-oelghoul@linux.ibm.com>
 <05ba9f68-58b7-4629-9a9b-cb87fcd7eb99-agordeev@linux.ibm.com>
 <b4b317e3-6e77-4729-8c11-2882e9898afd@linux.ibm.com>
 <74f1980f-5e0c-4e3c-bfc2-031844cfd6d7-agordeev@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <74f1980f-5e0c-4e3c-bfc2-031844cfd6d7-agordeev@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16742e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=5zxG-hZR5u3U-nPrLWAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 8-80JUTQIG4zvjF3OBuhMvDT_iqOe8TA
X-Proofpoint-GUID: 8-80JUTQIG4zvjF3OBuhMvDT_iqOe8TA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfX/k2BiK5isJcT
 TisqRYngYwfPWmFDx9IrZb/eNLuR6W7rISATq2ieh0jWLDUtqv9WCXDNjL6vIuI3p0V1kcZHEZd
 OP4TdMYcSrZhZkRz+PpbEoI23vcxOcI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMyBTYWx0ZWRfXzfexv5F0ewYJ
 K1SCI9qKqXTN8qX588sDxYK23ZUQ0JAsTKGlrD3hSr4NUWi2a9Nry5G+SDnAPyzcDBMWLBVLmB2
 6MmEv+AAgzZa0K5dW9jGfBJD7+fVsiQ/hz+uOCyZofccSwwnM7mik4BZtLV5bjhdm/zaB7W7Off
 8BCBFB/z/qrWmyXeq8RTG2KgQsN8nTy+Hv37KUggmoPrMHBH5s85Nen+523SW/00QiX6fosbeHR
 Fmxocp8ApAksL1f0xm034fcFAqyebyu5XVuTi9P2Q4UkcVNJbBE2nrEETnYT7SLG0vdnTsUlYFz
 RYAzQ/AyGgCE9g6sIHaDq8P4NmDcHlq05wuHomq3QLdv/Cbjy07LMr8yLJk5D19pA8TKRL86wDA
 HFkjQLEVumQUCblhXawDKKqYuKPBbtiEzVVFCsE6nKJO8AJFktu5Vc6XMx2MihJQpx/xzkKnIUJ
 AS3U7vg0Zy/S1BN1MQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070023

On Fri, Dec 04, 2026 at 04:22:46PM +0100, Alexander Gordeev wrote:
> On Fri, Dec 04, 2026 at 09:54:34AM -0500, Omar Elghoul wrote:
> > Polite ping, seems like this fell off the radar :) Thanks!
> 
> The series is on the branch below and in -next starting from
> next-20261119.

Hi Alex,

Are we on track for getting this series upstream via s390 tree?

Thanks!

> > > Applied and put on a branch, as agreed:
> > > 
> > > git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git zpci-meas-enh
