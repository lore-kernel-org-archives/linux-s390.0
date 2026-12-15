Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347269;
	b=vhUciU2bwqETdHwQ/jfJXaaOn4Etk1vXQB/56Fd/WccprSsyqDPnrjXzCHMgKjDXEmMm
	 v3gIme+ibadKWm7n4RciTjTMXkP7N/vy9ub5oi9zG904lNel/rtX88w/dzi4lzyCuWxZ2
	 AKqfsM26TFEnfck+BEvu5LKKz8hcQAzVkDI7U6TE/eC4rI7WcsJDPR88B1I/cy0Jm6kKF
	 9Qc0has0a0yfU/99o4CG5LtgQKkBQdYj05l0MVJcLR9B/ywC5g57oi3atJJ0Czqr96356
	 F06OGTNDSOeLvPjJNTnm+g/BhuPK9rrW9On1p7C89Xtm05I8DtTowKZrknfklLq/Hmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=chaBUVVKxqRGmWFtP6PtKvwtQ1X/Q+0ZfgaWhf5kR7c=;
	b=v1QJi7A/ohb991DYKff6HKgc8FFJdUoNMJllhPgcmmh9U59UbiPbAqNlbTVmNzFd+6+V
	 rthAurD3XbEqVj+Y+d31A6uDq1flW/1PTas/lXTjigtVbsX26o+Hx0pf3sJvnurCh8I8U
	 Z8YIgjTlFnbgwmF2ODzuBmMJaUgR3JdDhGuxpYRrh5MS5HHm84XxgW+ZQ974oUyHybGZO
	 BJNUU5HuQHQ+lLrNfQdNUprRRo1ol2joPRcg8qX+MFq9kTMaoiFFiB6sJX2EK+zRDuUb7
	 Ns1UMJbQIwmjNzL4ouVqGB52b8UKIQKCOAKcMbk6YRvjXe3nwS64Sg0L5zTOAHISY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="Q5b/Xt+A";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B1B606A33D;
	Tue, 15 Dec 2026 15:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B1B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Q5b/Xt+A
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0ALb3134661;
	Tue, 15 Dec 2026 15:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=chaBUV
	VKxqRGmWFtP6PtKvwtQ1X/Q+0ZfgaWhf5kR7c=; b=Q5b/Xt+AwGN8/qA1EubaFb
	1TXqW8/dAMTToMiYiaXerXG7v9p5tlNDqXLOzO/8Icp84ixmILcaL46EjjGVRCvZ
	JXMIM3RkDjCNR3Lkk77Q92Ke4FMTV8u3pJTqskqO0MX+Z+cu/tpqbpb3vkvC40JF
	RqJ3d3vWdVygKhALKyShkFLvyaBGPd+2dLZuGoXnStuSMg98RyyfyDX7vWfZJJ1w
	t8vmY9cbsOkLb5OuPVz7YB/0cSQkYgmwQTbVGCL5EeEPJeFrFwZPYliAmRZge7s3
	Za94cKG+UgP+LHh8xgXN8KiviBxETysMhtvUN2Hs/TosjqGTVfVNPGKYWjbBva/A
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemg2xk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:07:46 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4L5v1379055;
	Tue, 15 Dec 2026 15:07:46 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghr4d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:07:46 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFF7iop26346128
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:07:44 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BEF625805E;
	Tue, 15 Dec 2026 15:07:44 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7C94358045;
	Tue, 15 Dec 2026 15:07:43 +0000 (GMT)
Received: from [9.61.48.250] (unknown [9.61.48.250])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:07:43 +0000 (GMT)
Message-ID: <de65499e-1b10-4584-9610-ecb4a03b72f7@linux.ibm.com>
Date: Tue, 15 Dec 2026 10:07:43 -0500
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
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-3-jjherne@linux.ibm.com>
Content-Language: en-US
From: Matthew Rosato <mjrosato@linux.ibm.com>
In-Reply-To: <20261211183954.526982-3-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXzr5Rvz98mKv+
 b4WJeOOw79m0Kqp2zfluFfoipODvYnBTwB+qb1hiW9BEkDpQAUtm/nEwz/U/ZgUfLZ2s1MTmxYy
 jNeYI0K5l96jrCUTHr/5oGk4TLLxoe4=
X-Proofpoint-GUID: Oqovko2P8ItpanyHV5h-YFZe8kLpc9Qp
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b2157c2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=_zktLtGPTbP3E2KA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=3ACDWcLBB9VNUGnJh7wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Oqovko2P8ItpanyHV5h-YFZe8kLpc9Qp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX2Wxl7zLBXJRn
 NjH0W7xiLkRyp4CwCJcC4vcaHTwF1G1jIxsf9yPJjkF/3NH7kY56ODv7FNh+nMPOIPx0sYJBOQE
 CjNrH5OwAn2/psaVNEesZ4EWSjupAW9DLDXBSnPGoGi4fKIpbC7Li4KRCfxN2tkwDvaZE/m8C3V
 DD14rCvU0LJapE876qWS6SBHtcUoqeux7oQPeV6rZ1wCi4ZpWvPPPTZDSmaz1aoLVCBen/LbpLr
 0E2oEyIyCzlGXyqtznm9j6tLAlOYxBW3QFdFpI73L/EspK6LaWDlwICHHi+U0fEUAwlhoSFsupr
 XGGwNtWKKv8PZtFf/hKSaqGzpkuMW72qyIm2D9Xt2sLBtZrzAjOuFz2I0uY93q9ShgsXl0vblzR
 AJjNPtH8wjr7A86GfMoj+W2ZVuNbCEFsGaw0f1sSv1l/DfGszOmjHw+1+v9dx/hybNzqFMBFi/z
 2bfo4x9XHoE+BwF4ThA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

On 12/11/26 1:39 PM, Jason J. Herne wrote:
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

Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>


