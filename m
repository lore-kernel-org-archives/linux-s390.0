Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751256;
	b=EpJTUxa8V3zpHQLjRji+Mf2Ml9/zkawh3IDw5gJksqkQx6unuXLQb3UI2WXNVRPVwvKD
	 +5w/F1xOfpzkDlNHUb+foZdbiGgh73GoTx7Z7PIwU5F9YFNA0LoXCdWOCs9BFQ9liyTj5
	 jsdgo+dHepdu0VGbhJc4zbkkAd6I/GC6dILV2E9SlRlB/5VqAfAQJx6dNh3l7t3uppvfm
	 kQvXzZ5OMbmuQlKu59J3Uq9/kXKc24/cTPXd+Dca4v4CZP3cnVdI043eSAHWj7CHIMq/W
	 9Yfw7Nk9tq7ihOSR+q5KYxocb57kB/1IKGUPBRsKXINMTAhYBUTq0Ejjklcd6dTRhUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jUf7cc8TsHstmA8iZe5ThfPrbk/6Ly6S6uO8QJuWotk=;
	b=4gUb8oSYC7SbulV22dQFeohCzd+Pm1Eg/ko3/RH7BEE5lHyUk79fjKc0FLWG5D0Fb5TC
	 LAvFkaEjTL+vVC6zteEMUsDiJrrbOGQZa2V/o3drvcERu4BbXdu0O0nrZyaaFWN5OVmHA
	 9VuMD2cuUS9q4uQFGvKY7R3k6DhFnESylC0OEdqaH199HgsgrrKrK2g3hhSQ3lLzaYXwy
	 Y20CxtXUBpULCycVIBuUpRrrZ2mJslIVGB1jt1F4Z4ip5sMjP6NZvuWz2fnD6klE4O1f2
	 KBGMXKAgUNwsNQG5UEUpb5d8Ej59oJ7yd09fuFKM1OO/kKCW31Kn1SH/Z3OCMXXdpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K7P5EL3t;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B239F606A333
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 17:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B239F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K7P5EL3t
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HV1Xv1622463;
	Tue, 8 Dec 2026 17:34:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=jUf7cc
	8TsHstmA8iZe5ThfPrbk/6Ly6S6uO8QJuWotk=; b=K7P5EL3tQG60w29QhJFOhA
	tYRI7NiwnpF+GDt+uWZY8h+X0vxNPAooVPAxovBgaV9iOU7t3qS4h+nVO9Zg9nHA
	TbOOn6daPrvkZABhH7Rbqa+9aytlN7V87YFSIrZvtOi1cqMzQY6tKegn6wnLD5CN
	s8j7Ghdy9CFfzN9vzbCdDFrZfKJ9x/P8YPJlAn0xY+pXkMy2gHkJxxF8Np9WmOl0
	bUrLUf5HzelmNCnm6/X6VwqPsNRJJLJP3y2ZoKgdQeJTa3YZmbOU+9A6EZTQAq99
	79+IlQMM29LvDp+bZKFFfoJOajtVmx0CQHiW2pOk8E42p5JeS2DyQU3+KMWXYDBw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca437eu0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 17:34:13 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HJe8r3325336;
	Tue, 8 Dec 2026 17:34:13 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h36k6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 17:34:13 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8HYBRq63570240
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 17:34:11 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 66C1358066;
	Tue,  8 Dec 2026 17:34:11 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C92A458058;
	Tue,  8 Dec 2026 17:34:08 +0000 (GMT)
Received: from [9.111.68.129] (unknown [9.111.68.129])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 17:34:08 +0000 (GMT)
Message-ID: <59fe0997-b9e9-4afd-9b85-3e26eb4c824c@linux.ibm.com>
Date: Tue, 8 Dec 2026 18:34:07 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Vineeth Vijayan <vneethv@linux.ibm.com>
Subject: Re: [PATCH] s390/cio: Don't include <linux/mod_devicetable.h>
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Peter Oberparleiter <oberpar@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org
References: <20261207164307.976653-2-u.kleine-koenig@baylibre.com>
Content-Language: en-US
In-Reply-To: <20261207164307.976653-2-u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MiBTYWx0ZWRfX+0O3aG1nroWD
 qXTUcn1uXMGVm9ujyeWdrq2aBCV5H7Y2jdS6yhifYooAB/700Lzj0rzELMtBtfk6O7vo5ju9G/X
 km5q0FKXmt7jCMZkaVtTfkB3H6WZFaW0FBk+W+RACiCuOVELo62YmgL5XPXR+cdAXAEJ3l4uSIa
 Y2Ow+vRJ7BHvqCP6guCohZ+kbH00E5zsySVuiIWC8EKQUVbJmtotSYG+uokdUB+4/3Gg7FufRNG
 AFeed666S8QYkVnuG57IACLFnhXFk5hSkSHogKKe8mBv9UOsW1lTJueXdk+I5vYNcHfrJgADvVN
 TbjF0vEngjaSavIfEQYhbdMEQ06WDvI9JUrEliBASqCTVPICYLPd2v3yOes9+1LM5wN3uJPBag5
 aXuoQKxC4ekSCDnD5uyX7T3qDAh0tblQvNYi6Uq5BVTlgBKk794Agvk9ezAvv7rW3kqaPCjLYWx
 IZmTe7/nGLeH497iIFQ==
X-Proofpoint-GUID: QOZkYVKn3gC4aWldUDtVTfV0kV1GiQbQ
X-Proofpoint-ORIG-GUID: QOZkYVKn3gC4aWldUDtVTfV0kV1GiQbQ
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b183f96 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=IpJZQVW2AAAA:8
 a=VnNF1IyMAAAA:8 a=fckq_RIdcRBJB25Pp-8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MiBTYWx0ZWRfX2bSr/vBaQYGh
 GlytNjyQfCWABzUH0KaJeXbWTO9nyhMpSi506lv/HjLea6h70k6K/fYIcfGxXVUwnZIxFNa7UNq
 IYGwW0XbxEEfseFMJqsFqpYMIeFEc64=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080062



On 12/7/26 5:43 PM, Uwe Kleine-König wrote:
> The consumers of drivers/s390/cio/cio.h only use two different
> *_device_id structs:
> 
> 	$ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id| 
> hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id| 
> input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id| 
> mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id| 
> mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id| 
> pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" $(git grep -l cio\\.h drivers/s390/cio) drivers/s390/cio/cio.h | sort -u
> 	drivers/s390/cio/chsc_sch.c:css_device_id
> 	drivers/s390/cio/css.c:css_device_id
> 	drivers/s390/cio/css.h:css_device_id
> 	drivers/s390/cio/device.c:ccw_device_id
> 	drivers/s390/cio/device.c:css_device_id
> 	drivers/s390/cio/eadm_sch.c:css_device_id
> 
> drivers/s390/cio/device.c includes <asm/ccwdev.h> which provdies

Nit:

s/provdies/provides/

> ccw_device_id. So including <linux/device-id/css.h> instead of
> <linux/mod_devicetable.h> is enough to keep all drivers building.
> 
> The change passed an allmodconfig build for ARCH=s390 and brings us one
> step closer to the goal of removing <linux/mod_devicetable.h>.
> 
> Signed-off-by: Uwe Kleine-König<u.kleine-koenig@baylibre.com>-- snip --

Otherwise,
Reviewed-by: Vineeth Vijayan <vneethv@linux.ibm.com>

Thank you Uwe.
