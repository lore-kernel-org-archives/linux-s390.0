Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740021;
	b=FvMhJ55C5fgZ5xGw8g+gRFnstu2jGKWFQyf/U/141nUjaHZbvPnlgg9eRdXf8eKf4e9c
	 nQPeWuTGZ6nimDX6O2rrGOj0cBm01Jm4wSzToBXgTvvletY2gtDfwNyv+SYzcfE4Z2wqe
	 81YTxc362FG25Ruf70EOdCk11nMVeRGBA0qPs4lu5xd8OUvoJJmsebbqjVch0ZNFJ68nM
	 N/ArzifEIXpeBF7C85Ty/tB/78Plmh2sDRp9N5wngdeCUgOnb9hzX/vh2Yu+1ZQJT5zZf
	 W/SyGka0b0bM/UmTzuFSLwyk4ggGcK03fZXcRmj/CZ95bKBq73n2Fp/hML52449LHaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3w531RuNVEGTVtGtiowgkuV7SqMRknjLzyEArZFepw8=;
	b=Qa0WM+xS6edO/kwtFlNQttbhO6MF2fuvHhce7MGsaBMyJqsE9Uj4RT5pnsT779aqQIRG
	 cujwcAA5Ko+F8+/Iu7DGuCJYwRk3Wm0hX3aOReMNEquAkU7uoVh6a/sOxs543vnZGjrfj
	 JJAzVO59FPGE7s5YdanT9Nihm+4wiwKzet6lD6eTAavbR3pP6mfb7gDnrc1NTs5glol7j
	 GwR3YLYj6i4xNZb2cypdKch3uaSmmvbMgus0qP1uwX8ilUS3xEaIWeztIrEEwM/pu2MoZ
	 3o34xMToUxvLkuIDGziUcMpxfwAGHGvlwUKSMkpVxGzwLdFZoYMpO6qSTCggs5aHZGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kyzyHHyj;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EC6606A31D;
	Tue,  8 Dec 2026 14:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kyzyHHyj
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUIRm996672;
	Tue, 8 Dec 2026 14:26:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3w531R
	uNVEGTVtGtiowgkuV7SqMRknjLzyEArZFepw8=; b=kyzyHHyj6PqOAMKmVBDkNl
	yyLI8pa87nae83ety78rbMByb5MYFuuPfLP1csujQHxT9kiKVDtEU2h3mSho4L16
	ZWyXjYpsRwJpzd8Jc9EO9gn9VPdtOdLpD3jy4RZnXkAn6hNyxnA/bjGzCmq5ed4c
	zgO0uT4QEod1CNwGcFwE4NPZ1UnhZ1cFwVFjYjZUmSfneMNf/bkJZClWwEqsovfR
	jfrDM9aj1zZARjL6Yjrny9Q0NsXwKG4BH22UXBTeQfTtjvc0RsbA92lr+R8ot8+B
	lrb3U+M84iHhbS9byGGpqAoYYyXNbJR+6wVYG2T/brtCnBgVEJwXZDy5G/AGAcBg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436k1v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:26:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYK5R4030372;
	Tue, 8 Dec 2026 14:26:56 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjgrjy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:26:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8EQtLg26936006
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 14:26:55 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2B6B058062;
	Tue,  8 Dec 2026 14:26:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 328C358064;
	Tue,  8 Dec 2026 14:26:52 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 14:26:51 +0000 (GMT)
Message-ID: <01f12440-44bc-492b-97c4-d6d73d4c91c2@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:26:51 +0100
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
Subject: Re: [PATCH v2] vfio/ccw: Flush notoper_work before returning from
 reset
To: Yuho Choi <oss.patchbox@gmail.com>, Eric Farman <farman@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>
Cc: Halil Pasic <pasic@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Vineeth Vijayan <vneethv@linux.ibm.com>,
        Peter Oberparleiter <oberpar@linux.ibm.com>,
        Alex Williamson <alex@shazbot.org>, Jason Gunthorpe <jgg@ziepe.ca>,
        linux-s390@vger.kernel.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106191029.469837-2-oss.patchbox@gmail.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261106191029.469837-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfX5qDQEaBvPnSM
 gNMwmbjVFsZXZl0gpkWsqa3woZy2XcfnkhPx9/2BgPjXNc/Vz9NqpSx9LpB9YhCUpX4WTfGcW4z
 CGGvwxdbsmvVwF3MgUqmGHyg0JuqgppE2ng7Z5h/PkpKCdf10adEQ3jZj6a/CVuiG2E2SQNclja
 95EW30zYK+hlURiP6S558Kl8zVOeSaLLOUA8qb8AFcisTjLZTOFFkPA2o7JaiCQOYD3tShD0LLB
 D5/6/ZTNSFKxuZSNW2ybtxi2vvMlFMwu0tBHX6R++AL86oQRs4/OEoJzDCe/x3/DWVMJ595ku5E
 30ZLAwEy9wJSLU8uQ5QpPHXfJ3+yh2s1Ir9ba9bupNKt0Tp34YnrSQIgEPXLRH6Uo1q2vIDUdyc
 d3PV8jyV271lnIMUo++/63dEKYIuI9cmW1eCITS7gZWKnw5xE8acvDeq+CQErICmcgDheJxNRFC
 c/XOeN3BXRQRNhPEsvg==
X-Proofpoint-GUID: FmzgV9t4zLz-3cVJtCvHInXIn4ffbTme
X-Proofpoint-ORIG-GUID: PYlNqJVLYtHzRJEwTBnTgcuye1qd6HT-
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1813b1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=j86MWrGpEffbpk0kQdUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfX1rNtWWw882rZ
 OUGhOI2SCBtby2D6Z85PM8VDhD/8P/JCm7OmODO94ht91Kx6Z4ybhKyjqN1L93m8EuctZLOfCOg
 tdemqCHtwI2/omuDeUDpGT5egu7wkSg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080048


Am 06.11.26 um 20:10 schrieb Yuho Choi:
> vfio_ccw_dma_unmap() is the DMA invalidation callback, which must unpin
> the pages covering the range before it returns.  It calls
> vfio_ccw_mdev_reset(), which raises a CLOSE event.
> 
> On the normal path fsm_close() calls cp_free() itself, so the pages are
> unpinned synchronously.  But if the subchannel cannot be disabled or
> quiesced, fsm_close() falls through to a NOT_OPER event.  Since commit
> 0c11f61a876e ("s390/vfio_ccw: Move cp cleanup out of not operational"),
> fsm_notoper() only queues notoper_work, which is where cp_free() then
> runs.  That commit flushes the work in vfio_ccw_mdev_close_device() and
> vfio_ccw_mdev_release_dev(), but nothing waits for it on the reset
> path, so the callback returns with the pages still pinned.
> 
> Because notoper_work runs asynchronously, vfio_dma_do_unmap() can exhaust
> its 10 retries before cp_free() completes, hitting BUG_ON(++retries > 10)
> and taking the host down.  A further CLOSE cannot help either, as both
> CLOSE and OPEN are fsm_nop in the NOT_OPER state.
> 
> Flush notoper_work after the CLOSE event, as vfio_ccw_mdev_close_device()
> already does.  The flush returns immediately when the work was never
> queued, so the normal path is unaffected.
> 
> Fixes: 0c11f61a876e ("s390/vfio_ccw: Move cp cleanup out of not operational")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> v2:
> - Point the Fixes tag at 0c11f61a876e, which moved cp_free() into
>    notoper_work. v1 named ce4b4657ff18 by mistake.
> - Mention that commit in the changelog.
> - Rebased on v7.4-rc1.
> 
> v1: https://lore.kernel.org/r/20260922164928.477669-1-oss.patchbox@gmail.com/
> 
> Found by code review. Cross-compiled for s390 with gcc 14.2.0, W=1 clean,
> but not tested on s390 hardware and I have no reproducer.
> 
> VFIO_DEVICE_RESET also reaches vfio_ccw_mdev_reset() and benefits from
> this flush, ensuring channel program memory is cleanly released before
> the reset ioctl returns.
> 
> On locking: the flush is not called with io_mutex held.  cp_iova_pinned()
> takes and drops it before vfio_ccw_mdev_reset() runs, vfio_ccw_fsm_event()
> takes no lock, and the VFIO_DEVICE_RESET path holds nothing.  This matches
> vfio_ccw_mdev_close_device(), which already flushes the same work.
> 
>   drivers/s390/cio/vfio_ccw_ops.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/s390/cio/vfio_ccw_ops.c b/drivers/s390/cio/vfio_ccw_ops.c
> index 5ce91285c7d5..8e0a2edbd34a 100644
> --- a/drivers/s390/cio/vfio_ccw_ops.c
> +++ b/drivers/s390/cio/vfio_ccw_ops.c
> @@ -25,6 +25,14 @@ static int vfio_ccw_mdev_reset(struct vfio_ccw_private *private)
>   	 * and re-opening the mdev, return an error.
>   	 */
>   	vfio_ccw_fsm_event(private, VFIO_CCW_EVENT_CLOSE);
> +
> +	/*
> +	 * A failed CLOSE leaves the FSM Not Operational and defers cp_free()
> +	 * to notoper_work. Wait for it, so the channel program pages are
> +	 * unpinned before this returns.
> +	 */
> +	flush_work(&private->notoper_work);
> +
>   	vfio_ccw_fsm_event(private, VFIO_CCW_EVENT_OPEN);
>   	if (private->state == VFIO_CCW_STATE_NOT_OPER)
>   		return -EINVAL;
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4

Thanks, queued.
