Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295353;
	b=pEWiEFUmvWW62zY8cC08xgl7Jj8QBghb8ekh0x6xL6f8tBa3+UtCbX1Ccs8Nk1PGrs/J
	 b+Sk2WwP6sZ2kTnJH9G3N5Zaq1vxKmeAORU3BNT7FgSDUNjXFfpzSGxH8BBaDadu5snIw
	 ax9LfWJUGtPXD6hRuD1vQF7oxhWQSAulEtJWKYVUfRiacpQsM47T+o4g62hC1x/CVbQsD
	 MhvutWKoZdUESoQH8di3zICkjEQ/4aMD3e88Fm1almEEQGln9d2SmnmSurvA/OeseT8fc
	 wo3gIjfbZhNkdJZvEXgukbQn6vEuHtwPqwiKI1CiGi/LwRu60IGSgr9dZkeJtBBHmeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oBWHLvSP6tkfDkFZpf+8zVHeEcb9HGfs2Hr/yV1hD94=;
	b=SKXfzkSlIChdLkuhSOtk8rRVhXiMCSMicbOApF8ZcvK5oy8j7y5U1dxUUuJH2xWOHKbP
	 EvSYbSt+eIIYqlTm+giTMF2BziziDqU5CIhcz9p3aTU/19yS1T0aB28c09hwBt6PcDYiY
	 YGnxb9FiIXtdsOwupP/5zDTRCG9vLlobbyCvCScIkKYg1gMEz+gUTEkFTaltMttZIP5UG
	 ompwuH5EtdOGZnxCG8/up7YJ7ZdxENWjQKs7yA3H563awODxG2DmPqYY7O7+pa1YP7Zz1
	 Hmiciw+TVmMt2pmbRa4cOkE0sJYT9gKZl6HH6LbYWpwPJKDdB3J6H/7o/IQLTwCvtBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aHjpxBXd;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5E4606A322
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 10:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aHjpxBXd
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYgMG1527159
	for <linux-s390@vger.kernel.org>; Thu, 3 Dec 2026 10:55:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=oBWHLvSP6tkfDkFZpf+8zVHeEcb9HG
	fs2Hr/yV1hD94=; b=aHjpxBXd9G+LqZp/9dfD+KELHeaD2D+/S5lsPc1ethHgyD
	z3ajHDjrMs3s0tBg/rpc0A8a8FMV+iXGxaBeveBBCxVNw4mHxvA0W51baBd5Fo8f
	YCSnPA61hxr1pqazNS+PMk5doQnH4dumBmdbaIyV1x79RN3khgJQWqzagbfW2mk2
	9m6rnzeuQCsIuXO71sgb2FqD5gIvavayagqnKAtcKqzIAEuVgqVT65ZlvpjFDcMq
	vJthYL8Olb3CcjXeQ+X+c/DWHVXxIeDD5n6nIV00jInXmOxPCN+7p3K8b8ODCNFy
	7tcP7c5NaG/m/ER4ZZo9/klgxx1vBNhplJQlYasg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtegaa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 10:55:51 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJSY3289347
	for <linux-s390@vger.kernel.org>; Thu, 3 Dec 2026 10:55:51 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1gdk9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 10:55:51 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3AtlQP39911688
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 10:55:47 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5095720043;
	Thu,  3 Dec 2026 10:55:47 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2881C20040;
	Thu,  3 Dec 2026 10:55:47 +0000 (GMT)
Received: from localhost (unknown [9.87.136.173])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 10:55:47 +0000 (GMT)
From: Alexander Egorenkov <egorenar@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: oberpar@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: Re: [PATCH v8 0/5] s390/sclp: Misc fixes
In-Reply-To: <20261130073628.446638Abe-agordeev@linux.ibm.com>
References: <20261110113047.238367-1-egorenar@linux.ibm.com>
 <20261130073628.446638Abe-agordeev@linux.ibm.com>
Date: Thu, 03 Dec 2026 11:55:46 +0100
Message-ID: <87pkvivdjh.fsf@li-0ccc18cc-2c67-11b2-a85c-a193851e4c5d.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: tMUw_wfe9YhQajL_8tQieVxW4E8CYzmi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXy1NInr/6XbHr
 YX6sUKp7NUK/sO3r9uMh8cS1dnhYOQkTEUnTE4uUW7EDJhu1oWtEx2lnSTjOsxAMvBLnHp2n1uu
 94jYZgDJoaUi/PNpaiHpX08Q93fU8OI0tVImJ0xDTAmpW8UaVxU4SzI0AOpeHuqLInFKyRdJFeQ
 5Z4QkEluIhrzAPWGdRfOCDzHy0u+q37H3eNXrINfHAbw6KL4kn/1OXGbM+4rN++hGkaBF+6v9O3
 Z9DqqeLcCXdzCQ4TvFUU6SeP2a1oWPMoJN4aLV9TFF5p3O7hOe2CHQU02hPlOsTUADbqq8QVrNP
 bDUl1Gk2+S6xzq7RND7Dhw+HT8J2kX65Yq5oVXol3Ie6VNSGWLMxSlQL2FNcQ4KNPMy4etSawoe
 K4DwPfvKANhvL28l+/yt5QfsKWC89g+juP93+gXKpKUSSV07+hQwWAmGh1Y93Oa4/LsEMuvDz9i
 HbRGiP/zIKiX1eOqicg==
X-Proofpoint-GUID: tMUw_wfe9YhQajL_8tQieVxW4E8CYzmi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/yZf0djEctR4
 HNTkei7KefOnNRlcwGmOrG5lwfT2XNM++uZkmHezbaKTo4pjNAkiNblOgro5McVLcK+676J22/W
 syUZzV6nBbS0oeDVq5JG7tFsfhJURps=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b114ab7 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=20hTBSGf9xPyECK4fOIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

Alexander Gordeev <agordeev@linux.ibm.com> writes:

> On Tue, Nov 10, 2026 at 12:30:42PM +0100, Alexander Egorenkov wrote:
>> This series consists of several fixes for the s390 SCLP driver.
> ...
>
> Hi Alexander,
>
>> Alexander Egorenkov (5):
>>   s390/sclp: Make parsing of received event buffers more robust
>>   s390/sclp: Introduce macro sclp_gds_for_each()
>>   s390/sclp_tty: Make use of sclp_gds_for_each()
>>   s390/sclp_ocf: Fix computation of length of GDS values
>>   s390/sclp: Ensure no callback gets called after sclp_unregister()
>>     returns
>> 
>>  drivers/s390/char/sclp.c     | 43 +++++++++++++++++++++++++++---------
>>  drivers/s390/char/sclp.h     | 22 +++++++++++++-----
>>  drivers/s390/char/sclp_ocf.c |  4 ++--
>>  drivers/s390/char/sclp_tty.c | 21 ++++++++----------
>>  4 files changed, 60 insertions(+), 30 deletions(-)
>
> Could you please fix checkpatch CHECKs in patches 2 and 4
> and also align backslashes '\' similarily to other macros
> in patch 2?

I fixed backslash alignments and most CHECKS findings
but these ones are hard/impossible to fix like the ones in include/linux/list.h

----------------------------------------------------------------------
Commit bfa5867f5f93 ("s390/sclp: Introduce macro sclp_gds_for_each()")
----------------------------------------------------------------------
CHECK: Macro argument reuse 'v' - possible side-effects?
#38: FILE: drivers/s390/char/sclp.h:363:
+#define sclp_gds_for_each(v, n, start, end)						\
+	for ((n) = (void *)(end) - (void *)(start), (v) = (typeof(v))(start);		\
+	     (n) >= sizeof(*(v)) && (v)->length >= sizeof(*(v)) && (v)->length <= (n);	\
+	     (n) -= (v)->length, (v) = (void *)(v) + (v)->length)


Here the side-effect of updating v is intentional because it is the loop
variable and its change must be visible to the loop instructions. Please
see where the macro is used.




CHECK: Macro argument reuse 'n' - possible side-effects?
#38: FILE: drivers/s390/char/sclp.h:363:
+#define sclp_gds_for_each(v, n, start, end)						\
+	for ((n) = (void *)(end) - (void *)(start), (v) = (typeof(v))(start);		\
+	     (n) >= sizeof(*(v)) && (v)->length >= sizeof(*(v)) && (v)->length <= (n);	\
+	     (n) -= (v)->length, (v) = (void *)(v) + (v)->length)

Here is the side-effect also intentional, n is used to track number of
bytes left to read. Unfortunately, it is not possible to use a loop-local
variable here because v is of different type. 



CHECK: Macro argument reuse 'start' - possible side-effects?
#38: FILE: drivers/s390/char/sclp.h:363:
+#define sclp_gds_for_each(v, n, start, end)						\
+	for ((n) = (void *)(end) - (void *)(start), (v) = (typeof(v))(start);		\
+	     (n) >= sizeof(*(v)) && (v)->length >= sizeof(*(v)) && (v)->length <= (n);	\
+	     (n) -= (v)->length, (v) = (void *)(v) + (v)->length)


Here i'm confused because start is used only to initialize the
variables n and v.
