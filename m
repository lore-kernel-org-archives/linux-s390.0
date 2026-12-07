Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675768;
	b=JnLyb7LakMc+cYhWWSIjp2YNbkMuXmlXWf1Fnmr2YvKsLUjAXttflxUOQwBkPnvWuB8n
	 J341hUnIUnU1oshJJjwSdpETlrD2uurSP6BrrqDFbl0gTrtNjxIG6lCWpIH3hUUShKRo3
	 ogMCe1ymWRDhvckm8r4is+KHvbhy3EPtnVPlD0+tEeHsQ9rILFyE1FZOey4B2qDwKUu2w
	 pFn4KNa4bNhVqkiwHw58FuylgvDvCBxhp3stn8QO5tRCpF3Kc31kngqyPoLv7PUcVdzKj
	 JRciNn0oM8axONqIBQ2G1QqZJxRDTcdyxRsMnFpa9KwXHFwlXpv0bI4ci3JRAauYc3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2ZboLJywBrb2OPOj8y24aPIhmxUuiUin5X8QndXHGZ8=;
	b=YNA+402zYhRq/0kC6ldTTXX8KgWk2ETTlNAkIwEX5wdWffjQs1xWzo4Dzewa7Z29P5bf
	 8Zk3Cbdw6R+omJQby+cdVSpEy2EEjkJsxTjy6ucW/jLI2NkfuZz1xRhMtf7c0frlYLqKw
	 zBcZpbsVT2KfbelBqdUEQLKIac8chTQYl/EaKH0sHkbM3hfFJHiXuFqcbJ0TlTlnmtN6y
	 rq7NUdKhcN+x/MCXWF2MaOxAjF9s0PtyNNnYg79YcmzM6QcZG6LA/LO5L5iyUtO/u4kpg
	 TWNuAVactnv+g/t0cFRl7dTI6V/yGwzclJqESTcnbP3wtdfL8xG8p2si4eC+EN4N+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss+IAIol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2650606A31C
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 20:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss+IAIol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79F261F00936;
	Mon,  7 Dec 2026 20:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675768;
	bh=2ZboLJywBrb2OPOj8y24aPIhmxUuiUin5X8QndXHGZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ss+IAIold9MKdoMuWaG2lAGbz8K+Yn+LCxw7YJD5EApuWYXk6pDvFrjhZRS3JTW/H
	 WK+6yVmVMaSCyp282/utEgquKbsg+5gNBgmWy+9WzGsQew8nvXV2iRSSHE2YObAzip
	 LHkHASQqYrFottFPzjmB4IhEZmFwt8pSL6DSjEQU9ghKsYi4mFPw0DU8O8IGGsrhrt
	 X5CQgUGQb+jQU5OOjdBbYCum2iTpGFD3ZU+lfyNZLDMrkEnDAdHvM2BFqogbEN6f8/
	 JD7KEnodzKfJhBF3IgXF7b9b2BebxtyTLGxdPS5DSreP/gKU44lp/XMmECsUHC8pWM
	 cgOOE6rFtjjTw==
Message-ID: <sashiko-outbox-255036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] s390/kdump: Add crashkernel CMA support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Zaslonko" <zaslonko@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: "Ilya Leoshkevich" <iii@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Jiri
 Bohac" <jbohac@suse.cz>, "Jonathan Corbet" <corbet@lwn.net>, "Usama Arif" <usama.arif@linux.dev>, linux-s390@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:36:07 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 4, 5, 7, and 8: no issues found.
- Patch 1 ("s390/kdump: Enable crashkernel CMA infrastructure"): 2
  potential issues (2 Low)
- Patch 2 ("s390/kdump: Reserve crashkernel CMA memory"): 1 potential
  issue (1 Medium)
- Patch 3 ("s390/kexec: Pass crashkernel CMA ranges to the kdump..."): 1
  potential issue (1 Low)
- Patch 6 ("s390/kdump: Use crashkernel CMA memory in the kdump..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-3 and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175424.3406=
224-1-zaslonko@linux.ibm.com
