Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749321;
	b=b5h5Rk3YcnhHd8cIkZX6D/PFdrC6w36k9oH6qa+Q+71eRivkSaZIaitIxhHZQ81HkaXF
	 WgUQGzNIy4ZqDQ1oF5M2RdQu5aRYva0EkT5h+eNgQqqukLqu77cYB6UCjS06ht6IJ2wVO
	 +V4kWar34IvNvFazCk+Etj/QJKFAr7VnnBWcUSVqInwqRIWZWqXu+wUodQiobMZBqoQ8S
	 chJl1c/87c/nVXhVwkQUjK6pYA0Y/6YKKY1boZ8Ma6A84CZdg6aXqlgvSjvnW4kmKI1tb
	 uLNzRmM/Ml9jkMUxgcGNz2zJLY0wP8GfDEqKMo2xaiaaac11kRDmOOH+uCHb/m/el8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jJe5G1mo3Ost6zCFIfSADP9s45fLDX+n6qM98l/L48M=;
	b=5ASe4Uva3y4rRHS+smyh7L48rChO2cOFryfDQLcKR+/058mbveMm/o6ZvMJiXgm+lDhM
	 wEhH0NlPnfSQFwgaE6vEDKlHu2MPnjJwHh78lw1VGeMcecCmMgxVi1rePiwiXPjeXQ7aQ
	 KoNUt9TpJ4+TIx8dqEA5VCzZ30c2n3gZTJVz+N4ujZuosFq2++bNQtiP/D3brJSwbXkow
	 QaRosbVWZZvIJk9nntMdxexb2SY0peF2FP9nV/yU0HM9TP4BgK3sRssW6WyjAmQwyWSBC
	 D6ju+qh4WY6Bslti17+f5QshXay4mq4sQEHhjxfo23L/0HXNuu7uex7IUdHN7GSpCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lZEpnKCA;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D105606A31D;
	Tue,  8 Dec 2026 17:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D105606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lZEpnKCA
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F06ZB3700643;
	Tue, 8 Dec 2026 17:01:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=jJe5G1
	mo3Ost6zCFIfSADP9s45fLDX+n6qM98l/L48M=; b=lZEpnKCAWaJD6H20VZD8wl
	KSpr5zuY0+5RsSup7xRxmYOeX11OmBvtZtfVJUhXk+JP9BaNWkPmWaMfkGFQqbB0
	zNxF8zB4IU+4NehljNWwAYvNq/HIWH8qNutSAB26lrCi9HMah8Of+UjMdfJDLpvR
	RQWq22X2uU7c2iQQ0U7Dt6mgwBagnBWV3+WE4IXrVJk2JKCYeXi0GWPcTwa6Ac6s
	IiXJdvuEYufMQ14Yokh9eocnpAfPBiO9atYJCYcFVMSU202JX98Hjobfs3tA5fIf
	lM/14PH3zXkcI3qAhvy0dEOhH2V8fZnRmcYcxxDKiJ17iGWA3TT2HYJvMxPQWOSw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qq5wk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 17:01:59 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnGEO3548043;
	Tue, 8 Dec 2026 17:01:58 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavua3s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 17:01:58 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8H1vXM15532748
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 17:01:57 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 231D458077;
	Tue,  8 Dec 2026 17:01:57 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 48CAD5805E;
	Tue,  8 Dec 2026 17:01:56 +0000 (GMT)
Received: from [9.61.8.178] (unknown [9.61.8.178])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 17:01:56 +0000 (GMT)
Message-ID: <34eb07f8-17ab-48b3-b1c6-ac811fca818f@linux.ibm.com>
Date: Tue, 8 Dec 2026 12:01:55 -0500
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
Subject: Re: [PATCH v2 2/7] s390/vfio-ap: Re-filter the shadow APCB when a
 guest is attached
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-3-jjherne@linux.ibm.com>
Content-Language: en-US
From: Anthony Krowiak <akrowiak@linux.ibm.com>
In-Reply-To: <20261208103550.408508-3-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: ZpjXzyzEy4JLRxFHlWPnPCBJYD11tZ4c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX0xDiblpJUl7V
 q3T8wGaJSJ/0EC7khZSffMCXPzCGxh+qnDTuy+8ja6uH2TzW6U/KNQ8jP4+rdALMPl5i1CDroyP
 uKUNN91MrPA1VrL3ndGNNCeH91wPNlSwE3vvlViIy1SBMQMScNP3yAhX1QNGq3aiPVo7QhN+v1R
 2xgrsBlzQr/Fz15LITcVf8QlITpVL8VUJ9shEyWaoomhqPvfXKmSHvYH37pd/SuIqvlCMZa5D0n
 3R9lKYS0u4SpVGy9A6NK4bsR37JeaQqyLwge/5IBh8gPxpXA+CW16okdgqjkVvUgdXDxyC9Udtb
 gUdtpwFl5XgMfkj29BBAL1VtW8V6iSX15oEphLdx28DhFE1Qs+EJpj0b9grWyfzuZ6kyKGAT/wI
 HdrgXEhmwKWZVnva+y6FZ3mThSTwntW9KRTg2m1sdtva5kwGZTgTYePDoJ50DAwW2hhOfpLXCHd
 0kTZGwQVYYJk+KK7+/Q==
X-Proofpoint-ORIG-GUID: ZpjXzyzEy4JLRxFHlWPnPCBJYD11tZ4c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX1seq82yl7vaJ
 t/1wQQS4zKwgkp9W1Yyn22V5OKxBxz2V6ZGV9f9OVPnHRg3dwo4PEJSmqf9DlxVu0Y6gChzF7Y8
 LoYnOjcGzM+SsUOTkj0k37NQZ6IVMDo=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b183807 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=_zktLtGPTbP3E2KA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=Q3zMm00m_7GDCfoS9HEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080060



On 12/8/26 5:35 AM, Jason J. Herne wrote:
> vfio_ap_mdev_set_kvm() pushes matrix_mdev->shadow_apcb to the guest
> without recomputing it. The shadow APCB is only updated by
> vfio_ap_mdev_filter_matrix(), which runs when the configuration
> changes, not when a guest is attached. A queue whose reset was not
> confirmed during the previous guest's teardown (reset_status is not
> AP_RESPONSE_NORMAL) can therefore remain in shadow_apcb and be handed,
> unreset, to the next guest that opens the mdev, breaking guest-to-guest
> isolation.
> 
> Re-run vfio_ap_mdev_filter_matrix() before updating the guest's APCB so
> a queue that is not passable is never made available to the new guest.
> 
> Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on queue reset operation")

Commit a681226c675c introduces _ap_queue_passable() which modified
vfio_ap_mdev_filter_matrix() to allow passthrough for all queues with
reset state normal, deconfigured, or checkstopped. This is only
peripherally related to this patch.

I think these two Fixes tags would be more appropriate because they both
introduce calls to set the guest's AP configuration using the
shadow_apcb without filtering.

Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP 
resources assigned to mdev")

Fixes: 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices 
when assigned/unassigned")

With the above change, or if you can find even more relevant Fixes
commits:

Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>


> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> ---
>   drivers/s390/crypto/vfio_ap_ops.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
> index 10430b9446db..dfb3928d4dc2 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> @@ -1832,6 +1832,7 @@ static const struct attribute_group *vfio_ap_mdev_attr_groups[] = {
>   static int vfio_ap_mdev_set_kvm(struct ap_matrix_mdev *matrix_mdev,
>   				struct file *kvm_file)
>   {
> +	DECLARE_BITMAP(apm_filtered, AP_DEVICES);
>   	struct kvm *kvm;
>   
>   	if (!kvm_file)
> @@ -1850,6 +1851,13 @@ static int vfio_ap_mdev_set_kvm(struct ap_matrix_mdev *matrix_mdev,
>   		kvm->arch.crypto.pqap_hook = &matrix_mdev->pqap_hook;
>   
>   		matrix_mdev->kvm = kvm;
> +		/*
> +		 * The queue state may have changed since shadow_apcb was last
> +		 * computed (e.g., a reset that was not confirmed when the
> +		 * previous guest was torn down). Re-filter so a queue that is
> +		 * not passable is never handed to this guest.
> +		 */
> +		vfio_ap_mdev_filter_matrix(matrix_mdev, apm_filtered);
>   		vfio_ap_mdev_update_guest_apcb(matrix_mdev);
>   		release_update_locks_for_kvm(kvm);
>   	}

