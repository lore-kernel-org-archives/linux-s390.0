Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344391;
	b=hAlMciom39JZi4WMkRJiNbwxavoUJCo2RiXtMkmh0ephMaF6r2tyldZOJDqkdOu35hU4
	 Ail4LlUh1P42onP6LKRXpBQWVSHnyOnjFYSb2RDDEfPmaQkzz9hODAEW7vDTz0KSO3ck/
	 d4jHLzEAb+PFsa0djC5z5oV60wjxdHbfUVjbQBWov+42ZXXmVSf+pyToBZy83XQcltv7z
	 7KQVTKxiav1PB50enyaKhgVdDAQJ9T26+yDKUvADWS2Fl3NLy64HikrBzIBopW8dJIZZ8
	 f9VtOqr++UL+P8IUI2PgTCjf0WtAlSIdrOn9aF1WpkJHA+h1X/zBBMlLaamI76g7SZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=20e+TxMjZZ03KuznHuf+52whHmUVvByfnGqSh1V96xU=;
	b=n1sCdMH/zojyYqsiByQ2v7qYAstU6lR1HrUqOpkzyyx858CWDe+wGveFiUE3Po5UsOxx
	 fIoFc9Nnzc7HKmmhqSo0AuIYGTFD4kSLerM+40sMjaKNjnu51Cdoc8j/2b5InPise5fgE
	 LUBwX5K1k6QV62jp7TRqmgzssJ29PmLVa3rAzs80S3kXKmHmTg1kHXeuHONLIFU2FW/z3
	 zD9A7A8px+eXnVf49T9dn/1WeoQoyObHULtxGYxb1NyK9Q3d+PT/eKg/u7mBfLjeEaPzZ
	 Bpk/2d8Zj7caMWVHIBWl8AIWMmw6Qpbf8MglNyUaFQgQT8qhAQFH7ZQDGh4nCsbsnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="dnW1/jd4";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9CA606A327;
	Tue, 15 Dec 2026 14:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dnW1/jd4
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0QLd665107;
	Tue, 15 Dec 2026 14:19:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=20e+Tx
	MjZZ03KuznHuf+52whHmUVvByfnGqSh1V96xU=; b=dnW1/jd4nJsbeGFKUE0p0F
	RB4JfSsBm3Tu3cGTKt3cUvWWcaFMPb6A7SN0ObPpVyloX4kdleSu7F4owljQ9D+N
	ULRnsNnQSEPunGNPSvlQ3/y3TycgXiTm5yahtmVQrjX/FFSVa8ihfCPINFtqjeDP
	NEIE7NdVW8I/+VSxdi5HG1E4+Vhsqntx8xjdvZuT1LoMuxx3pYQKC1Kq72QtquMC
	meXBLskH4l/QVL+UMEQHWbiB/3MDdgHpSW+CjQLpsjrIrhuqtHHaViE7za9mWRZF
	aucpzCAyVYTQ1AzIYXZ43icharIZVg7oOvxFc+7hEsRMEP9Vh+w14j7B2LJbSYJg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmf5wk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:19:49 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4OIQ1780460;
	Tue, 15 Dec 2026 14:19:49 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvhthp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:19:49 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFEJmh051839246
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:19:48 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6B35F58050;
	Tue, 15 Dec 2026 14:19:48 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1EE6558045;
	Tue, 15 Dec 2026 14:19:47 +0000 (GMT)
Received: from [9.61.48.250] (unknown [9.61.48.250])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:19:46 +0000 (GMT)
Message-ID: <0a84ffa2-f546-4661-a82c-8d563d3ff770@linux.ibm.com>
Date: Tue, 15 Dec 2026 09:19:46 -0500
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
Subject: Re: [PATCH v3 5/7] s390/vfio-ap: Reject PQAP(AQIC) for queues
 filtered from the guest's APCB
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        borntraeger@linux.ibm.com, agordeev@linux.ibm.com, gor@linux.ibm.com,
        hca@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-6-jjherne@linux.ibm.com>
From: Matthew Rosato <mjrosato@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261211183954.526982-6-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b214c85 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=wz-q9LsIGq0B9sU6xaoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: KCmo6Xd7WtpFFer6JF1nX_Wfb3pzYZPZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX9DV1nJG3y/g1
 FADXiX9dfb549r80u8+nPEDInecVQqGVYEMkMIxtnNH4eCLvDKiIUbcg8ss+PrKQD440traXuUX
 qvRn3YvR2KDybFIIf7o1Bwjlnk61X7k=
X-Proofpoint-GUID: KCmo6Xd7WtpFFer6JF1nX_Wfb3pzYZPZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXxDSLSGz2FHVv
 SdiDoHdgrWnRUXZOZ67g1bJAXK0R1UU+w2l5QWT333nOerS7azGqi6MLzUazBulvcgDBtS3hjqT
 J7CJ7NBhNZn/dh8749wVch5GxhlDnnY64vRF3BE5jYN2olpRx2DrBHV+SAlYdSuVCpLzyG0oywi
 fy1fFO5j/urxAc0MxTX/K/VP7wSiiU2V0LCoOoMSPJUOo+Ov6o9IMGl3gIYEVejwqL8Zs8giirF
 8VnxevRD3fdjWkaTawSD8hbP6aYdXEYloikLrJvtuC7HGH8cxulHYUyxAssuWLNJFWCRmTS5+nS
 qXqnJ1Spm29U0fZB1MXXmfBacBblBZs6yh0a8jGzAgbgnAFif3kWjt40k9bPLUC2COmP4UIlMLt
 QbVjQ4UiAvM37QEaTLHABLQ9JiOvAtOGEMGgSpfhKiyXKvT2kOPYq75INHc049MgsQBathduRuM
 MI+nCnR8cL85rO0Cmkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

On 12/11/26 1:39 PM, Jason J. Herne wrote:
> handle_pqap() looks up the target queue in the mdev's queue table but
> does not check whether the queue is in the guest's shadow APCB. A queue
> that has been filtered from the APCB stays in that table, so a guest
> can still issue PQAP(AQIC) against it, pin a NIB page, register a GISC
> and arm interrupts.
> 
> A filtered queue is not available to the guest. Fail the request with
> AP_RESPONSE_Q_NOT_AVAIL, as is done for a queue that is not bound to
> the vfio_ap driver. This also ensures that a filtered queue holds no
> AQIC resources that later paths would have to clean up.
> 
> Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP resources assigned to mdev")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>

Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>

