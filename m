Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026388;
	b=0uJf7lm3gnSfuPM25sjCEvE4Ac7+aeiFgnZ6nWKE466W0qv0X8JrxQ3qLEM+7C2IMjbF
	 nvrjkVzrM1XrjmPuHSLwSeR7BT24jXWrzkXI2qXdV9rGVQvRi1XKWTnBWpZQ5flwUHzL3
	 xo5RyUl9ZPQRt0GIgTuZgMKZNYi/K50b/yVlW7PLSYkUPDbk/3FpoXmGSRHrCrdLjrm1x
	 Uq0DBxV4jyoQOY6RbkyZflCpM/W90pvLvE5Ro1OZ0gu4OV1HRcqoveTCE1DhhoV7Jv1SC
	 jnAJcJNtLTbp9NZLcscnRDkFjI5RuyuP9Bvk+2axf5dAH1n3P65iuVVXcz5WyPBUMDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:MIME-Version:Date:From:To:Cc:
	 Subject:Reply-To:Mail-Reply-To:In-Reply-To:References:Message-ID:
	 X-Sender:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nR+mEDkuHRg7iDMrVEI/UZqooe37AvGcNqbNdZjlbqA=;
	b=xOx2UjVZkaHqz21KDzd5aPHW7FyQQPay2hMC+yGEjW6hp2xXETj36OMGtUuoJHVAVd2a
	 nx6hynap8zHTSMrKGSCjXXiu/6UCEIEDYBkRcmW70P8BO9Z+IkQNCFY75UCTl0jMXiMZV
	 MpV9ZKlp/iiCgOvySFwwT4A3CsTjDSJ3cr9/1KyT81bDzs0f16pV9WCdQRX07Qi0V0GBo
	 Uu5DKgU0zG3rXFZH0piH/3lV+WzPEH6Wfo5UsOMJ9Mybh/mBMgjXjr67F/kYptgTHUw8L
	 vqxFBUdehNRJpZdm5tfVFPgVWC61H2RxFBFYilQ9rM2IEPSKmbW5Sn7xNF1dE449s/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IBM0sths;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBA9606A31C;
	Mon, 30 Nov 2026 08:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBA9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IBM0sths
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5ZSLC2325511;
	Mon, 30 Nov 2026 08:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=pp1;
	 bh=nR+mEDkuHRg7iDMrVEI/UZqooe37AvGcNqbNdZjlbqA=; b=IBM0sthsQGp3
	wvQCfQhR/dnQEQV7e4S91BrqI8Ivlm6hxMeQOFUZiuOsCNarasyeIgCl+VxWPQRN
	KLBW3CjgQcSrQxm3F+VAeqeBAwp6qdxVcfMU1PXjXwTOBBskPCbUBIMEW2GlZ/5w
	AFtRoGUOEntBdHTyY67GxRfzmdLC3vzr0efLLIxvRCLZlpr/QmngUXeqY6wEZE5I
	v3fpfqwrbkjiflca/7TzFsFt7wC/ebbJiIG1LMbVBkLLzw6bB9Mu6/HSfQwvDL5x
	cLOB6VF3j7jxvHQrTBboEAOfgGSCSL6wyMCz4Sp2nT0AXgzvQXodj8oia/QOnxYm
	2MFUFNqHdw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pktxfas-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 08:13:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5JM8R2581421;
	Mon, 30 Nov 2026 08:13:03 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bggbxrg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 08:13:02 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU8D1Is23921174
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 08:13:01 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2701D5805D;
	Mon, 30 Nov 2026 08:13:01 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50BF758052;
	Mon, 30 Nov 2026 08:13:00 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 08:13:00 +0000 (GMT)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 09:13:00 +0100
From: Harald Freudenberger <freude@linux.ibm.com>
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Eric Farman
 <farman@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Tony
 Krowiak <akrowiak@linux.ibm.com>,
        Jason Herne <jjherne@linux.ibm.com>,
        Holger Dengler <dengler@linux.ibm.com>,
        Alex Williamson <alex@shazbot.org>,
        Vineeth Vijayan <vneethv@linux.ibm.com>,
        Peter Oberparleiter
 <oberpar@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>, linux-s390@vger.kernel.org,
        kvm@vger.kernel.org,
        Christian Borntraeger
 <borntraeger@linux.ibm.com>
Subject: Re: [PATCH v2 04/10] s390/vfio: Allow untainted use of
 driver_override
Reply-To: freude@linux.ibm.com
Mail-Reply-To: freude@linux.ibm.com
In-Reply-To: <a53e12ad841fb18e45b3cf7a4580846943ed0c6d.1795171088.git.u.kleine-koenig@baylibre.com>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <a53e12ad841fb18e45b3cf7a4580846943ed0c6d.1795171088.git.u.kleine-koenig@baylibre.com>
Message-ID: <4a316c675095b996706b05fe50778929@linux.ibm.com>
X-Sender: freude@linux.ibm.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b0d300f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=r1p2_3pzAAAA:8
 a=IpJZQVW2AAAA:8 a=z35-EVE0VDah9DZEyN4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=r_pkcD-q9-ctt7trBg_g:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX3eKLR/1zVEB3
 NJ6iS+PpPrEuWWAtMgtY4a4RASBx8dCvvKrIbcOteXd/h1GcmkM6ePvLrGVJepAnFVeDuwi02f2
 XiD4TAN0pOcxYtUxgQovgJZfIf4Kts3cdm7H6xaI6XJuiClW7ZGM9i5QN04LLCUbaDkfVL/PNAt
 NA/hTgS+1cweoPQ+qixgeTxg/9jJQZiPvG9qgArdsaTcF0TO+2CDaWjOFbAm9tT+mVNwB3G9JA4
 b4JJJ5SjQIc5mASiWjU5ZxkJyKkOI4QhiJlOetNkXKuVpUrfhEeKxwY1DZVKt7mzpQMz80w8JOj
 zD+e6FonWCw0wdB7uSO3g1B4qEzXDJJPsieCWptQpHJMXOIgUpXckreD8gL5J1xf7Q75SAsfauS
 vdP/jrb+vwYyMRC4heRLKM62V21iKbI/usTsbneN1Aj3tzNLHUou9zJN7q3CWq2DgiHtJfx8+M5
 Xz9m7PVRQXZ/bmwVeqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXy4PJo+pGoRFN
 AoqI1ote3gldFvEA3eRoKpA0jUrNFKTKcN6PaGObF3TsdIbMSmMv73oDu4HLrNUyjjz1WvoHgTQ
 l+tI+1EBACLnbqXeoCa18T/7qKtfunM=
X-Proofpoint-ORIG-GUID: 43hmrCPT3grO5UWHmjrzdISqwsO-Ymh_
X-Proofpoint-GUID: 43hmrCPT3grO5UWHmjrzdISqwsO-Ymh_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032

On 2026-11-20 12:11, Uwe Kleine-König wrote:
> From: Alex Williamson <alex@shazbot.org>
> 
> The vfio_ap and vfio_ccw drivers bind devices through driver_override.
> With the introduction of the support_driver_override flag in the core
> driver struct, it's now required for drivers to declare themselves as
> driver_override compatible, otherwise driver_override bindings will be
> denied or generate a kernel taint.
> 
> Set the support_driver_override flag on the vfio_ap and vfio_ccw driver
> structs.
> 
> Signed-off-by: Alex Williamson <alex@shazbot.org>
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> ---
>  drivers/s390/cio/vfio_ccw_drv.c   | 1 +
>  drivers/s390/crypto/vfio_ap_drv.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/s390/cio/vfio_ccw_drv.c 
> b/drivers/s390/cio/vfio_ccw_drv.c
> index 7546bd137e4e..77765cde87f7 100644
> --- a/drivers/s390/cio/vfio_ccw_drv.c
> +++ b/drivers/s390/cio/vfio_ccw_drv.c
> @@ -375,6 +375,7 @@ static struct css_driver vfio_ccw_sch_driver = {
>  	.drv = {
>  		.name = "vfio_ccw",
>  		.owner = THIS_MODULE,
> +		.support_driver_override = true,
>  	},
>  	.subchannel_type = vfio_ccw_sch_ids,
>  	.irq = vfio_ccw_sch_irq,
> diff --git a/drivers/s390/crypto/vfio_ap_drv.c
> b/drivers/s390/crypto/vfio_ap_drv.c
> index 8e69ed286bb9..2d47dc643269 100644
> --- a/drivers/s390/crypto/vfio_ap_drv.c
> +++ b/drivers/s390/crypto/vfio_ap_drv.c
> @@ -62,6 +62,7 @@ static struct ap_driver vfio_ap_drv = {
>  	.on_config_changed = vfio_ap_on_cfg_changed,
>  	.on_scan_complete = vfio_ap_on_scan_complete,
>  	.ids = ap_queue_ids,
> +	.driver.support_driver_override = true,
>  };
> 
>  static void vfio_ap_matrix_dev_release(struct device *dev)

The patch for the zcrpyt driver zoo will come later via s390 subsystem
when this patch series has settled down.
