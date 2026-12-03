Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304918;
	b=oFvFeYNiQ10pXfWf0gCWD+n824+wucH3BJmRf8vV/CHzuA+nucpW7wzapFOEh3mjkuv0
	 fa7CbJ2YATnBbeMfvwfjQta4L+NMN0uSspvdMkNHG+/6yrbdqzvNEU5Tz5C7oxpwSIPnp
	 wtxeY6by8YJg7vH8fpgaxLvQo06jx1KLuJBY3d5WfmZX8DspndGVua7K2cXUD+uXyABEO
	 JhKZNWkKNZiMyfeGJ41kDH6i11OTlSd7K/rnzsCFWqzMhHsXjM4iwDdiusUbM7gb2JUqI
	 oVMPdn3S20b7ad4kyQKTttDUCUytRQx2i/s12LT/lL27cJcwTYA0LPTyAlDTOq+DO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:MIME-Version:Date:From:To:Cc:
	 Subject:Reply-To:Mail-Reply-To:In-Reply-To:References:Message-ID:
	 X-Sender:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6/K3e8H7znr+nO6AzwDVoeT2RFK//d23VmohoQJflek=;
	b=MBNjIojmNxi9hgbSStHKjZ4dqfl1Ga83akNpK5LG8aGBN/hgQeH7cL8Icx3VeplRJEZO
	 AagCMvppYm0jbeCum7+E0EXqne2RiDWzLoGTfoACMwMepwzzU2QhWEKrgF8o5g5ajMxLy
	 g0wt0sW//gZei6RZH7RGamB/b3aOWn8SRyTuFgCMAlR25x2gSeiTffWWTlqqvTNGk7Ht1
	 X+SSbqno2uRbNd7D2koB3b1oiNUU1qkl56jEXKx5AHQnsxoy3YdWb8W0nlJhduX1n6iOt
	 ryomzViLddC2gSjJ/8BF3MfyoiCpxF7EzjoMH9yf5XG2Gbg5Eac2SQ/DXmNaxuM9P/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qcYSX+jr;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D02E606A322;
	Thu,  3 Dec 2026 13:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D02E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qcYSX+jr
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DYbmY3534853;
	Thu, 3 Dec 2026 13:35:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=pp1;
	 bh=6/K3e8H7znr+nO6AzwDVoeT2RFK//d23VmohoQJflek=; b=qcYSX+jrgEdM
	MDh5ngYatepdqUFwi5N5j2evyk9KIo+Pm/FAuYxsXk2YQ2/UVYovJb1q+Xcs2roe
	S5k6X6KNZBWVWzDaGQve+fSN/vTZX7De4r8/43sdJAotf9hDFdNCMhCJkp3pe3Ck
	q6hofA4Uym5ImaZuyZZ9pl6mZR492sL5nbdHK3IgjDSLIjSGh4g/REnM3ZL6yRPC
	togmwBdMXJF52dIrQc03jWj5n7W0azzQsL30qjFXULoMYab4Yzvii4HDwnWzm16L
	nOb+O0cm9rYIDVWoLXMqCu1PoJrrUwTxvwCxVAxNJpGXovMM2LQJcC0onXR+Mgf1
	XZVV1vfzbQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp674d6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 13:35:16 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DJFO2605074;
	Thu, 3 Dec 2026 13:35:15 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h98dxr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 13:35:15 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3DZEdN4260586
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 13:35:14 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34EFC5805D;
	Thu,  3 Dec 2026 13:35:14 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A793958043;
	Thu,  3 Dec 2026 13:35:13 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 13:35:13 +0000 (GMT)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 14:35:13 +0100
From: Harald Freudenberger <freude@linux.ibm.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Holger Dengler <dengler@linux.ibm.com>,
        Heiko Carstens
 <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] s390/zcrypt: Put the opened zcdn device in
 zcrypt_release()
Reply-To: freude@linux.ibm.com
Mail-Reply-To: freude@linux.ibm.com
In-Reply-To: <20261203032056.db46df7057fc.zcrypt-zcdn@gmail.com>
References: <20261203032056.db46df7057fc.zcrypt-zcdn@gmail.com>
Message-ID: <0255af62c9dae8f4fae58729a8d11b4d@linux.ibm.com>
X-Sender: freude@linux.ibm.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: jlgcbbWUZbm9V61cogOHDeqRPEFboLg2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX4JZUZlI27BYZ
 nNiDIi/dbD6LIb6QI7MKZcoH+V6RxA9Cb9aU2LWenRFD/4C5qEwskXgri7qT1EiiW4YSU+q+utT
 9ZRcU0WYs7n0CpNnbl7WjrXuvGQ1nTw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX4CXTx/LFE6MU
 wCS+lObpPNFtKjrb9GwXvlDP5n38dS8+sgFmnd935RC4nJJKlATn1kEE3UrSJvwVbTrxQxUiyPG
 r+nHB4do+nAERU0vQhl1m6L8jEWxIxZnLxduNGnHr2WlrrcFrfGq07DudjaypEMa2y+zb84SJUV
 qOR45R8Uqt1QIs397oG9gsDZpSEge3Eq53GqXU+BUtwHPta8k3AgjSfqlsrKiU6wZQNLr3P3fd/
 eEG70LHGtjuRM+sNR/hEXNmjX75PRrU9+NOWi9nY31105wZPnNu+u9M2ObVlZsO9zXkyz2zQj5S
 Cn6QMgIjynpzNGBEoRIGN0dIi/xlrZL+E+Bo4k1zhT3ZT+WapeQpQTY1lEhSSrnn9qQbHg/hs3N
 TalQk4tOd5Kubcq9KkLC9lZqXjSzP3ZaMg4F5ERr635XVelT0K4pasDTlZyjqGByrbLzg6dF0jJ
 YYTcMfVihHkDUm3FNUg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b117014 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=tTRM63VUnMVJrjqRZvoA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: JNoZkQOrjHZtpH9NzuCTAxuBLNd21CVg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 2026-12-03 07:27, Yige Jiang wrote:
> zcrypt_open() keeps the device reference returned by
> find_zcdndev_by_devt() and stores a pointer to that device's 
> permissions
> in filp->private_data. zcrypt_release() instead looks the device up
> again by its devt and drops two references on the result.
> 
> If the original zcdn device is destroyed while the file is open, the
> lookup can find no device or a new device using the same minor. The
> original reference then leaks. In the latter case the replacement
> device also loses a reference it never handed out, which can cause
> use-after-free when it is subsequently destroyed.
> 
> Recover the originally opened device from filp->private_data and put
> only that device. The global ap_perms pointer identifies files for
> which zcrypt_open() took no zcdn reference.
> 
> Fixes: 00fab2350e6b ("s390/zcrypt: multiple zcrypt device nodes 
> support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Based on s390 fixes as merged in next-20261201.
> Compile-tested on next-20261104: s390x, GCC 14.2.0, W=1,
> CONFIG_AP=y and CONFIG_ZCRYPT=m.
> Baseline and patched objects built without warnings.
> The code changes are the same as in that build.
> No hardware or runtime test was performed.
> 
>  drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
>  1 file changed, 7 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/s390/crypto/zcrypt_api.c 
> b/drivers/s390/crypto/zcrypt_api.c
> index
> 80435fd8e6ad6107a4d47a811b223b35eed5a160..ae3b4b4babec8eaf8e996ccdc3c1babae3074d9f
> 100644
> --- a/drivers/s390/crypto/zcrypt_api.c
> +++ b/drivers/s390/crypto/zcrypt_api.c
> @@ -528,17 +528,14 @@ static int zcrypt_open(struct inode *inode,
> struct file *filp)
>   */
>  static int zcrypt_release(struct inode *inode, struct file *filp)
>  {
> -	if (filp->f_inode->i_cdev == &zcrypt_cdev) {
> -		struct zcdn_device *zcdndev;
> +	struct ap_perms *perms = filp->private_data;
> 
> -		mutex_lock(&ap_attr_mutex);
> -		zcdndev = find_zcdndev_by_devt(filp->f_inode->i_rdev);
> -		mutex_unlock(&ap_attr_mutex);
> -		if (zcdndev) {
> -			/* 2 puts here: one for find, one for open */
> -			put_device(&zcdndev->device);
> -			put_device(&zcdndev->device);
> -		}
> +	/* put the reference zcrypt_open() took on this zcdn device */
> +	if (perms != &ap_perms) {
> +		struct zcdn_device *zcdndev =
> +			container_of(perms, struct zcdn_device, perms);
> +
> +		put_device(&zcdndev->device);
>  	}
> 
>  	atomic_dec(&zcrypt_open_count);
> 
> base-commit: a07bc01bec2337151166442b15047b8861c4b23e

Thanks for this fix, I will take care to pick this fix for the s390 
subsystem.
Reviewed-by: Harald Freudenberger <freude@linux.ibm.com>

