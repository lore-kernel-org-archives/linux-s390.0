Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333574;
	b=P+iV0eZlL8tlwoM8Neb594bRyTYu//JKFGBQSrJX4b5bXPcsPP/q7s59YcNXwmMvqIH6
	 HrDbbZpjEGdBZVfiOg25w1kT1ulK/Taeo7Qd8PTqG/U4tuYI1obJ4aNRaKLaOOzzgKy8D
	 0B05Q4SJYnEpFXwIqV5HDFPkPt7LuYaLZlUMKdIMmapMyIyVBhJVg4DDvmrTwVnMIFYJi
	 JgSXy6CWzL/w+I37gvfcLPWO6bxRgVG0kD4q+kEIxnrF/G0/kZGrMlFsLpONqtMRKCO2m
	 rfE+STCx3SqjkFC5KcFtJ5LumJjZ5JKeEhhRFELtOEn61gIFISzLn263hgMw0E1RMNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k+F1XpN2NrMMkEBiXQaREK4fQyaJ1J2XJAbD59gV6cs=;
	b=Yyb51i3NYNqRRtCkwJJgAg9a1H3DQXaHw984Wx+/+0Qagqa/uvuVM42wCIgNJGB/lLiS
	 RIJ2KLOJKrF4320B0aY1xCU6qrGA47vw6ZjU6AgjXBVjkRJkwfXkzSk1oUWhj9ZKlE2jI
	 ZKgPFSBB28p1K/10S43oVauXR4s/bZ5sctYfeM/5wAEVN2tRMEZcxXO4/On2BvRpd5ZQN
	 pAVtm8ZO6o/00T+ji5jtGv4WUV1A+jPuJpSCvpjfmOID5WgkrdsnSbO1FD1HgiZxfGnWV
	 g+IfB50S3aONCFno6vPpB36y/gjHU+wIewhRY+R24iI7J4cJp3uMyMLqdMgSBGYP2zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WwTL79Ls;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE66606A31D;
	Tue, 15 Dec 2026 11:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WwTL79Ls
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UTdJ3483509;
	Tue, 15 Dec 2026 11:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=k+F1Xp
	N2NrMMkEBiXQaREK4fQyaJ1J2XJAbD59gV6cs=; b=WwTL79LsXd0zR7/kmC0ftp
	2+LtJIhBGp0IYC0SY40NbW1/GWbtoSpawZ2PQsMt6voGU2TLTr5zfuwB/jvOnHKA
	AYH+7CzKCo7v6WW5evKlmYM8VVUPDwP+vbldRU/rA+U9sGVGWUU1iTcMolxGNrbK
	4TKJkKMwW2nVipm8wQHxUM1ZEyVpAKuRjUa8NYKWNsVk5KWMmGgAB+dhHuQd6e6q
	qAlSskqifMriT0E3N/a6iv7fjCORYht7qV3B/sODZLAyxhd1F8uYZvUitfxTXHJw
	os10wJoQucXTeKKf0rDfK070ZgVmZUaXwPDLBwFkChincJo7mX5t/YcOlSZy4CMw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw6uy1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:19:32 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8Pl2t1752686;
	Tue, 15 Dec 2026 11:19:32 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkps6sr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:19:32 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFBJUCV43516250
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 11:19:30 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 65AF95805A;
	Tue, 15 Dec 2026 11:19:30 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9538D5805F;
	Tue, 15 Dec 2026 11:19:27 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 11:19:27 +0000 (GMT)
Message-ID: <31b93390-2bed-4979-988e-9974ecee44e3@linux.ibm.com>
Date: Tue, 15 Dec 2026 12:19:26 +0100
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
Subject: Re: [PATCH v3 2/7] s390/vfio-ap: Re-filter the shadow APCB when a
 guest is attached
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-3-jjherne@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261211183954.526982-3-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b212244 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=_zktLtGPTbP3E2KA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=Q3zMm00m_7GDCfoS9HEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: s_Jo6-SwY2O-HrSzF1EYHHqPOkah9Qty
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX6AfNuF/qyXhv
 ZVEksUa3za46aceLXja4gjft+hR1WGBVrITVlPbvHEJeEibRJ8DPrD2gejkt1h//sf/rlZDgeyf
 +aYAwD1dKkogTXq4oP+Hv8Gk3yUl6MA=
X-Proofpoint-GUID: s_Jo6-SwY2O-HrSzF1EYHHqPOkah9Qty
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX/sunixmDLZxQ
 gtUFUtf9j/jGiOzC6tQtiLdmb4gzWDv2T8ZNKseGHhfU9kERUMblD74/7IO4+ZZyx4cfmqzXm2j
 oj1977jrpcMAC98T87BxSqdHGamZ3h/GvWogGUhacIp9Tnb+6sJd3ej37ZroF7XoPlHIbbto7LJ
 qL6G0c/IhA1pLnHD3WurYCMnTfSvVzxwKpiU+OWSd5fCqaVclYlYvK+Tr+3vAzE7KAYFFAgHaYB
 fshroa07OWV/HmIDi3xXwOlpjtYASOXcEmg6hNA18FIlC2WRVimC8gmWK8w+6JE/LOzLMUjwPgy
 rNwOY9sY8YqPo3E2Rdcq9xSeLqna2gDV1pcpcWN9C+2Tie57tzpRGXUPZ5n0owA/duUBz7j6gxw
 N5Kmbifhl2VAujl2PrxrKG4d9sPuP3N+TThDRq78y1eM7JiTk5UVMjsvgp1hZv5h4IgSVmfflz4
 LF97bBez5oQyOG3lg8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043



Am 11.12.26 um 19:39 schrieb Jason J. Herne:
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
> Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP resources assigned to mdev")
> Fixes: 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices when assigned/unassigned")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>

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

