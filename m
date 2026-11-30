Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044163;
	b=19pfcLPmJJfDffyJt0bECgsfDixGsGq29zU0VNdeqBKSvEmw6uYaqByxn1qfMLiFMipJ
	 AZmo62ZjkL7QH4ThFnr92LMpMhwQTdddrubX7gu4UtdX5LF1jyG7tSF/oTtdbqQ+QyN2r
	 T8+CkpMJDXz+O1eQcgfs81qnmteHCSGqpuGyv2pvdXgFLVeBw6kD9YnrVSu15xHIFgFbb
	 KUMmwYIeNxA0dDaZynUt2nJQQy8zAwn166WweJpjDBQIh0AtB5cmHP6C0dVqv6BXU0iNS
	 YM6rALg5FLH6ZlvQtm4lBkRMs+exUymt4buIpD5kt4wpGSDY8f37VZ7wCKMEh8vwzng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gBo5OslKmT8i/RlzVlKGDjEirOyxw32NJKDP8NjT90E=;
	b=UOqUCM7GD2t8hOhTwvOBoYVRa3u+6OHXukHunr/J0njh4Fs3uvU1U24v81JQvEjAm0bb
	 L+BH1lWahiKQjEIL3ebmymslco7avt1Jvj5OgrmSlN5Q/I9LhXJmMT66oDs0vXAB6czsO
	 W2yTESpKQ3AaTgb7eIpcD/a8+GNHbF62oR08ElBajC9cRSTPXtgfg6zHsoFUmtQw9ppH6
	 nMuOvpqp6Ssh7hBH9ocRz6casiwIzHain7rxRYTqS2EtAvrOk95OoP/jhLd6PqVjFLUPw
	 P7c7Isoy+kljEVUluesyX3NakLDV1TxfIM784JZRMPsx0jLkecSt8p5fpZSNYPwAL0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qMNciJsH;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955A0606A31C
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 13:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955A0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qMNciJsH
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YnKL2755884
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 13:09:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=gBo5OslKmT8i/RlzVlKGDjEirOyxw3
	2NJKDP8NjT90E=; b=qMNciJsHfv3TUYqxw6Q+4ZEcw7+HsFF2kcU4dOVFo8+GzP
	xamHXWQhLJG0ScuL17lmNiicK2a6ldiEnzAuxxy3pxpwG62TfOpFCxmyv1GxTH/G
	s3KxDT0ww2RWcBiVSBpCqR49FvWbQOyoboacktaZiALQqLxHv7tebOaNALFyNfWS
	+9ESeMGl5uFXQyJlj0rB9wZDce95caTm8w4+70h5CwHlXXQqurir1S35qZGfk1dY
	frX6lbi5MVqt9zN7/iXgMLz6/HoyUpzEDvLthMsXKFQKlk52IWpTgs7VJDfv1Wyf
	Mpp2tBSIX5wd36JUN1zFti4A4ZZd/sjhTwCGUctA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck7snn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 13:09:21 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YG8C3927079
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 13:09:20 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s5548-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 13:09:20 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUD9GWw53477754
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 13:09:16 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BC0DB2004B;
	Mon, 30 Nov 2026 13:09:16 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9908B20043;
	Mon, 30 Nov 2026 13:09:16 +0000 (GMT)
Received: from localhost (unknown [9.111.17.135])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 13:09:16 +0000 (GMT)
From: Alexander Egorenkov <egorenar@linux.ibm.com>
To: Peter Oberparleiter <oberpar@linux.ibm.com>
Cc: gor@linux.ibm.com, hca@linux.ibm.com, agordeev@linux.ibm.com,
        borntraeger@linux.ibm.com, linux-s390@vger.kernel.org
Subject: Re: [PATCH v8 0/5] s390/sclp: Misc fixes
In-Reply-To: <a28f9b21-22e5-4ef4-9958-c12d8f24935c@linux.ibm.com>
References: <20261110113047.238367-1-egorenar@linux.ibm.com>
 <a28f9b21-22e5-4ef4-9958-c12d8f24935c@linux.ibm.com>
Date: Mon, 30 Nov 2026 14:09:16 +0100
Message-ID: <87cxrmwjnn.fsf@li-0ccc18cc-2c67-11b2-a85c-a193851e4c5d.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MiBTYWx0ZWRfXxkoHS1eO0Rwh
 ppkstAal3108FWte2fWbXC5CMfrEImwYPX1FSljngECF1L+ErjGwSt9oUQIgZhAO8f9u0FkzS1q
 Vu3Xq6acUBzGaXBCbGPbDNikO+2e6jo=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0d7581 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=R6U3SURC0wvjTcTYezIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MiBTYWx0ZWRfX1z0yxCJeKMIZ
 le0W6TLXCkRyPsx8qOjTrqNmw60uo/mcxpGTn5cY7zdKAT+TiS0uVFLayNLinhivKpwnHLSwZN0
 wojSNHFNMNpvAaCFXD4aFQ5th756UgTAjUwJjE1SH6rcZXzNzfXkZ29TXbHc06HINR8TkxTM4o/
 DuysuMMZ+7kY3/NCvf4CZA2Nm5FDA9T/XLeEvG6eNXYOadllzayULVyNWKnI4Sj7jxksNEClkB5
 WaCGFg10vGXahssWwx1gU4KDt1A0xFY19bMou7D/nDXEY3KPMC54oMjdzQmzNT0FKdWp+jzr4+1
 ES+WbVbnesf+Fkae9VogKxs4Ecum1En/O+lvaETHsp11jC/Mdq4ju6E65BXlYnyg8dzHr7Butq7
 AMyecS4iDuwIAwaayZuVIMdgMOsamCjXftEfmVSj8jyzsMVdmPMRhf8qNRAhGdBZwN8SggMzHU5
 RWbxokmeJ7w+r0Gui+A==
X-Proofpoint-GUID: NlRF_ywLJvA9dsuuujeqLg6yrOFK5NYv
X-Proofpoint-ORIG-GUID: NlRF_ywLJvA9dsuuujeqLg6yrOFK5NYv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300052

Peter Oberparleiter <oberpar@linux.ibm.com> writes:


> Series looks good to me. For patches 1-3:
>
> Reviewed-by: Peter Oberparleiter <oberpar@linux.ibm.com>
>
>
> -- 
> Peter Oberparleiter
> Linux on IBM Z Development - IBM Germany R&D

Thanks!
