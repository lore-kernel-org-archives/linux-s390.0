Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844836;
	b=FQrHG26GS/PawfADzZTGSyutwXN7ogNVifkwrEb7rjcJkZSvVBhdhXaRshjmc4GLVo5B
	 RvjsSxKsMtuunoruwHrXY3VXd4ZWbxV1uuLDHJ4GCn8ezEDlVm2ltZZJXuFca3iu6bLDk
	 +NHLl/xTDRF18U2rUkWjHn7wklGds3m5611RrlCYUijyscN8XPp898gTVvrBDSdbqhUQB
	 vseit5n1jAd0MwiX52Bd4hXByKDc6BIzjPVbtCNQrHYuc++noWPKWh1YdzCzmliVbyUm3
	 LlnTTMQFRRSTj3o1N7rE7BIK3DE+WGsyqmpIRH8yyVFy3KcfsJlF/XNybDvVy1aaF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fMhdMYRLAhRCmLP/8zc+x1hMfI2yu6+fRvk1mrK56Xo=;
	b=evCl4eQnrwGwYcQVm5OG6CXtIGmwT3DVxmcCT6tDvuC8dj499SyzjpRrhyy2N3UXdejx
	 dsiTp/nN+9hLh3+w2xj2A/dbIA1PSJy/xhG0S+x7/7xjE2L9AdJ9ezaEFtZuFEZHgFi0T
	 c1GrpSkMJM0UNwrTWzixjQcHYOchrXczOebj4lOHIj8SEw1DtwmxqDfJUa87z4Gy7P58u
	 fcihsvZ1W9/Q0EdCz3qIpEEq0tOeF3TPQDF3TVpFNCF8FC/UWdzCykBB7aQNKfx0gN7A4
	 irvPZOp9MgbGRRBkCBIfLyaMGSp+u+Hn50GX2xmClSALIMFgsKbU8jvbH5uPzu9/N5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq5Yy1GP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F760606A31D;
	Wed,  9 Dec 2026 19:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eq5Yy1GP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78291F00A06;
	Wed,  9 Dec 2026 19:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844836;
	bh=fMhdMYRLAhRCmLP/8zc+x1hMfI2yu6+fRvk1mrK56Xo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eq5Yy1GPcwORlrQ1DQ48xgl/OMKpnWy/ZeY452ERyyTMyW5NlfQp5YMX1rg14qz+3
	 CpS7zVfQPKP3f9IpwEf8yioxQEACA7oAFqXluzcYGQHrdZqDzpTbEqOGW7eODtHI9l
	 1U3nDo3WhVo+F8Iu++xVSnwp5ZrME0fDrk0HP10ZIFwrcqbMLXRvLmnQS0917a9ONH
	 1ZsyQmljKiK7B43i/nzKKzEcE1lqtnM6w0RHfhq8wbp3lMrGrEuE/UgyMqEma/LPK1
	 hN5Lsj6UKNNYVLytDRzASwgwDSGdWANM9A5KXVzdLW5Z0ByAxganV0q+SfJVKyDvaZ
	 QRtcyC940PHig==
Message-ID: <sashiko-outbox-259504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 00/16] syscalls: Add a shared table for all archs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>
Cc: linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:33:55 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 4, 6-8, and 10: no issues found.
- Patch 2 ("syscalls: Create unified partial table for all archs"): 4
  potential issues (4 Low)
- Patch 3 ("scripts/syscall.tbl: Use the common table"): 2 potential
  issues (2 Low)
- Patch 5 ("sparc: Use the common syscall table"): 1 potential issue (1
  Low)
- Patch 9 ("syscalls: Add an option for offsetting the common table"): 1
  potential issue (1 Low)
- Patch 11 ("alpha: Use the common syscall table"): 2 potential issues
  (1 Medium, 1 Low)
- Patch 12 ("syscalls: Avoid matching substrings in the ABI parsing"): 2
  potential issues (2 Low)
- Patch 13 ("arm: Reorganize syscall table and separated the ABIs"): 2
  potential issues (2 Low)
- Patch 14 ("arm: Use common syscall table"): 1 potential issue (1 Low)
- Patch 15 ("perf: Add an option for common table for build_tables()"):
  2 potential issues (2 Low)
- Patch 16 ("perf: Synchronize syscall tables with shared table"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 3, 5,
9, and 11-16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tonyk-sysc=
all_table-v11-0-6785839ca190@igalia.com
