Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722499;
	b=VW0hijhweHaoQIfv0H1Vh73NUv31hzglMQy58Pa81OWM+yXAAkKPFtMbpCjPkCJwuEj4
	 11OciKjT3qj439ox5BWegI0U0ZSI9csPTx6PlIw9yyjU0/sXSrI0vsmfmgixQA+A/NEuk
	 p1lZaCAitKEK4ZheKo/1Xu8aUZnKM4hMRTkTjGN/cJ5xIV/hRQJ7yByiEMUWh574Qzdmq
	 kpUIOxSFE+DRme7wsWTh/co9s1BJuERo62YUkXgvHOxHfTxw0FB+M4+rfP4+UMcFDsujj
	 8ZMhLxbVc2v0fJNUYXkgRLC0ods2LHP/YDNNLV4d9nU9ShkfP2KfmPNbIvtQgFvnRDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722499;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BpLqL+BiRshCVXCSp2E6CTfNCwsHgkTU+fqiThJC1Ik=;
	b=zJmPmPtudgk7n+ySECoEqMfDhQmYDc/hKX7pdYXb2SMiThu7AnxfN4tth6KblXn+BSgD
	 sV1Sl952dBl/LMh5l/bS+1gv87vSklidvA/kgcppBsnxMfJOeNARPCknOryCh2J/xY6U8
	 eZya3AgHyAK8PkISCjlgzl0rtoBKFp7vqJgI0ykrpSjXPwkBLGOxoAmG6VSKLHvXbVabd
	 YzwPbqG0fR18Ix5H7QYFP2gBwVjmiHix2wqTFo/75teA+0r/uDFgX+PKRTB97ePwjo5kQ
	 fgdj0/UWmBN+MOBpo8Dvf2Cui/PGmuCCwh49TwrUx13cZaqbvIyJKnfQabnR5ORbjFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZpNI80om;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51AA606A31D;
	Tue,  8 Dec 2026 09:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZpNI80om
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUp9B3168091;
	Tue, 8 Dec 2026 09:34:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=BpLqL+
	BiRshCVXCSp2E6CTfNCwsHgkTU+fqiThJC1Ik=; b=ZpNI80omguAw1RaaNCFyCR
	stFZchG8IxPSSjkuV3DfnQIj1BT5p4N5kC+jWh1qxmhUP7lrKNYaxaepuHJDY9Mi
	LPeKJcT8yaW/kOK4igQ/pzumjkXPnEwUIIm8bv0cOvpCCoWnJ/JgU/fs6HQcTVFU
	ssAmL962MMYThDYX8Xxz5uDNFy0FnbBXtk7IlN8a3q7XdFhNhdsbNBx5o+/b3dLE
	I4/CcgVg8rgXuuBYr7QGQa7kFhIugz5nyU0KS4vBbetQ6KtIF3gP6SLF14ilcDcb
	Jx4NriCUqZyi+skeMaQ++2UOgKNPHq3jWynfWSWb8aiT1q941NrU6VvpuWlGkBhw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca435j39-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:58 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88kqcL2906814;
	Tue, 8 Dec 2026 09:34:57 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpt05q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:57 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89Ytlv57540988
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:34:56 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DDC475805A;
	Tue,  8 Dec 2026 09:34:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 426B658054;
	Tue,  8 Dec 2026 09:34:55 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:34:55 +0000 (GMT)
Message-ID: <256b62b4-e6f3-4f37-9602-4aa2b8ee1fb5@linux.ibm.com>
Date: Tue, 8 Dec 2026 04:23:14 -0500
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
Subject: Re: [PATCH 4/5] s390/vfio-ap: clear matrix_mdev link for queues not
 reset on unassign
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261203214531.1395796-1-jjherne@linux.ibm.com>
 <20261203214531.1395796-5-jjherne@linux.ibm.com>
 <sashiko-outbox-248726@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-248726@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX/sNiFSBpB9YB
 WPPijq29I/EjUSnSxo6MqP7gIDDpLqaPvVUkZljPXHG/ILYnqj1qFsw4HrssWthcvxHCotEM2+a
 GDHSW25ycoCj1hiIV6GkMZKkTMxbqXGR9rcNHZO+QPDRZgPL3MnV36gT+AaY8o5EQl787876lFN
 by+kPd/rvTCvFA7AVlhb5VHZpbJd8OodpiGHRIbUBKwPo6Nm7Qwizh4olYxMvZ4cDNh+1/enm8r
 rOvYPgjhZozCKTrD9p9Zzdi08HHLrg70E5sLyHuevi7G/+9tAny4X+7PNrusEyCkVlVsIIYANMG
 6eBV3Wl4SXVwai3SSRSArTwtcf9yMK1zD1qCMOeeXGg6jnWKmWmUuzDX0k2t/XeK6Bx9OLyrPFO
 7NiU307T7/F/Cfx/+vN93Env5co0OI03BwoPfYZDvz1raOFG9mOokedD5w6lRgPDnOiOVL81xkL
 tQ8nShKK0lCe9IUJFoQ==
X-Proofpoint-GUID: zbz9pq569IeSW2DNh0u7ArvBUwwFNaUa
X-Proofpoint-ORIG-GUID: zbz9pq569IeSW2DNh0u7ArvBUwwFNaUa
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b17cf42 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=6R4UWIpF0rHEcdxki3wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX8U623UobWAEK
 Df4ITNDTvj3oEeEC64QzD1afPsVTvf0fC5p+Lc4b1yPKYPuFzhz3wONxHx2+ssyYijWWwBXELRA
 OV9ecORGVAqQqZWR3nF7rMLAR/gDUPk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 12/3/26 5:02 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] s390/vfio-ap: unreset unlink clears matrix_mdev with live AQIC
>    state
> --
> 
> commit 53e525cdd277ac2c49c6360db65bfb03dbc20712
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: clear matrix_mdev link for queues not reset on unassign
> 
> This commit clears q->matrix_mdev when unassigning an adapter or domain
> for queues not in shadow_apcb, and releases their AQIC resources first if
> they are no longer in matrix_dev->info.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index d460337e365f2..836551e9f65be 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -1173,6 +1173,22 @@ static struct vfio_ap_queue
>>   	return q;
>>   }
>>   
>> +/*
>> + * Unlink a queue that is not being reset. If it is no longer in the host's AP
>> + * configuration it is gone, but vfio_ap_mdev_remove_queue() can't release its
>> + * AQIC resources once the mdev link is cleared, so release them here.
>> + */
>> +static void vfio_ap_unlink_mdev_fr_unreset_queue(struct vfio_ap_queue *q)
>> +{
>> +	if (!test_bit_inv(AP_QID_CARD(q->apqn),
>> +			  (unsigned long *)matrix_dev->info.apm) ||
>> +	    !test_bit_inv(AP_QID_QUEUE(q->apqn),
>> +			  (unsigned long *)matrix_dev->info.aqm))
>> +		vfio_ap_free_aqic_resources(q);
>> +
>> +	vfio_ap_unlink_mdev_fr_queue(q);
>> +}
> 
> [Severity: High]
> Can this clear q->matrix_mdev while the queue still holds live AQIC
> resources and armed hardware interrupts?
> 
> A queue filtered out of shadow_apcb (for example, when a sibling queue on
> the same adapter is unbound) stays in qtable.queues and matrix_dev->info.
> Because handle_pqap() does not check shadow_apcb, a guest can still run
> PQAP(AQIC) on it to pin a NIB page, register a GISC, and arm interrupts.
> 
> Unassigning the adapter or domain then drops the queue from qtable.queues
> and clears q->matrix_mdev without resetting it.  Hardware interrupts stay
> armed against the guest's NIB and GISA, and the orphaned NIB pin causes
> vfio_dma_do_unmap() to hit BUG_ON(++retries > 10) on DMA unmap.
> 
> On the other branch where matrix_dev->info is clear, if the host re-adds
> the adapter before ap_scan_bus() removes the queue and the guest enables
> AQIC via handle_pqap(), vfio_ap_free_aqic_resources() unpins the NIB page
> without disabling hardware interrupts.
> 
> Resetting any queue with active AQIC state before clearing q->matrix_mdev,
> or rejecting queues outside shadow_apcb in handle_pqap(), would avoid
> leaving armed interrupts behind.

Agreed. V2 will have a new patch that address this issue by rejecting 
guest ACIQ requests to enable/disable interrupts for filtered  queues.

