Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742874;
	b=hOjxONynZxL91fmICbJ0uMLNd43V8Ps3+oug2F9wQ2V764epoADU55NZ5pRs63BwbkB8
	 JPKnfamWE34MBpJIMRZmWbe1hm2htus1jOpFbIdbgGjgzY3y/EQDqyOMRJojbWFufUP2s
	 T25DFyj352klDCb2ISApY1Cv1r+JNuwx7nr4DTJM6kUAqkHQBfJbKrZ9pFRmBxVXoFEzu
	 sgqvfCxDi5+VwKGSBCkgrG2QTYWboYuyu9B8scwJzjtoftVbnu1yBTUWGU3HRr9d0iYDN
	 XAeYoXRZmUvHBwn3PJsOsYTbSpAtl+t2JJIXfU5VDg+lFQuPS7MoS4BZh2ZfYC2pyyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LAiG9W3yFIoBbLWKHJbVdVut7OWiFDCmqccaDUUtbGk=;
	b=OnuZTHYsVnyfxxdvCYJZQ6SlRnqgq88pXJ8xg5Of4yNvAWqjXANuvsM/n4CpOyKKSmIj
	 ljbpyEnUnXQdGYXJjUrOWDOGSqdC8SUn1tAGEGA60aM4/x6o+29wb8H6MJZTVu5k/MsYo
	 9QZxOsLdLIJLIGj81OZm4IVxzjhw6XSBKauaL5YidnAlrDStqJr39hWcMvK137icq+WIx
	 7t3h9prSUy/IRcR7No6laDwpg2j+WLWxBG/L/hbKpbJilYkLIvfhDSCdMrPMartOwtvdZ
	 6mXllnIFdlc8dT8kgAyukpNmmy4ySgleQ5dmieA1wP/VhCkghR1IS0pQtYiVWipAsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nTCgvwQm;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3E9606A31D;
	Tue,  8 Dec 2026 15:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nTCgvwQm
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F06Vh3700616;
	Tue, 8 Dec 2026 15:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=LAiG9W
	3yFIoBbLWKHJbVdVut7OWiFDCmqccaDUUtbGk=; b=nTCgvwQm+3jzxnDmqRIT43
	NKHaF69ukMnTmm2XfJhQo7oYI+L6vCNAvYhpKd+DY/aJksCFxBJyC8mj2qVskH8z
	TmJdD8XBy+wIiQ5S2AQcr+S3QP0xoo6fKcLWFQJmK1G24A16SQapteA+QVDjtCe3
	6VWTs2SrlOj7FHPnr0gZRW2I5hZakzO8JwV1mtfZY6poGsECcBm5kdmUsNRuL9t8
	uNimqpIkpL2sgoPLEQOw0YpPy+DEc5MGKWwtFoyTK2PmVpR7Qg7fOqRPsZZpkU6Z
	2sP1KZHUS9B5qcXSIrwZDnMiLo4F0ktazoox/uqQlhSlfwc61bag0oSxJtOFaiSA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qpq4g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:14:32 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnFIX113276;
	Tue, 8 Dec 2026 15:14:32 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6gt7d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:14:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8FEU3v32899654
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:14:30 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 73AB258057;
	Tue,  8 Dec 2026 15:14:30 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 080B35805D;
	Tue,  8 Dec 2026 15:14:30 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:14:29 +0000 (GMT)
Message-ID: <dd9ac040-45a8-4f8e-b074-d8250e19f654@linux.ibm.com>
Date: Tue, 8 Dec 2026 10:04:27 -0500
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
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-3-jjherne@linux.ibm.com>
 <sashiko-outbox-256242@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-256242@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: bwOeQLBodbxRhxepvLf2Aqn1qBDubU-M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX6N0leuqbFQoE
 jYcc/d0KPki+DWhesnNp89KPyh7XXIpJzDYqBhZN6At0FnDS/mulbD9eYpC+80U4ZVRh0cC6NDv
 7lYhljksN3oz2bRFXv39KIBQH9JSM9P9vgpVYJtHQC43E7WIFVLIMYSqb/+UfVzPcpTN5gTPA9a
 uVlBsqG/uzfg+c7PlBRRQgsRJxRBNeQ2MlnOeKHLplClA8GKtqYsqNK52dtjx1ErVXCh0E8blJ/
 dDnHUi6cBN/ZP1ZAmHLRUZkp1AmjBtuM4OWbVCwuRnMuRVNfsMNqTi0Usc8qXsGJEAkbs+0a+Jv
 f1muP7mBZKeY+PNDrW+nhS5Lh+DqaBfE/CH6YgYb9TeTkFjbNRrQUdymUcXi5wVq0PxUlfJDwV0
 bRgMtbrxjBehUTPybANB55MU3UMzKPFIunrvgvW3ssI0xfe1dHi33lJ720omTCUo8Q1knC5O2J5
 f7/9dX4U2A1QQ6ccTYg==
X-Proofpoint-ORIG-GUID: bwOeQLBodbxRhxepvLf2Aqn1qBDubU-M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX6zYQYbUOwoEB
 7XaxfzLkhLodEke2ibIKS5OrnDk75xrlAD4aTLheDOeU5cwjUfpOunXwLHgvLOZbjcj4cD8/jG6
 QXFDsCNFNLO14UJykuvmykp+T4znNOQ=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b181ed9 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=_zktLtGPTbP3E2KA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=QewiPE_dX0LkB85tzkMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052



On 12/8/26 5:58 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] s390/vfio-ap: Fixes trailer cites a681226c675c instead of
>    70aeefe574cb
> --
> 
> commit 49b93d2bb8a902a6a75e1afb4ff3ced053d32413
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
>> s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>>
>> vfio_ap_mdev_set_kvm() pushes matrix_mdev->shadow_apcb to the guest
>> without recomputing it. The shadow APCB is only updated by
>> vfio_ap_mdev_filter_matrix(), which runs when the configuration
>> changes, not when a guest is attached. A queue whose reset was not
>> confirmed during the previous guest's teardown (reset_status is not
>> AP_RESPONSE_NORMAL) can therefore remain in shadow_apcb and be handed,
>> unreset, to the next guest that opens the mdev, breaking guest-to-guest
>> isolation.
>>
>> Re-run vfio_ap_mdev_filter_matrix() before updating the guest's APCB so
>> a queue that is not passable is never made available to the new guest.
>>
>> Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on queue reset operation")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> 
> [Severity: Low]
> Should the Fixes tag cite 70aeefe574cb ("s390/vfio-ap: reset queues after
> adapter/domain unassignment") instead of a681226c675c ("s390/vfio-ap:
> handle hardware checkstop state on queue reset operation")?
> 
> The cited commit only refactored the existing reset status check in
> vfio_ap_mdev_filter_matrix() into _queue_passable().  Ever since the
> earlier commit made filtering depend on the saved reset status, a failed
> reset in vfio_ap_mdev_unset_kvm() could remain in shadow_apcb on attach.
> 
> Citing the later commit can cause stable backport tooling to skip
> affected older branches such as 6.1.y and 6.6.y.

Yes, 70aeefe574cb is the better fit. Fixed for v3.

