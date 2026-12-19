Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658640;
	b=t+JqbWnXkuShRfBovBcEzrzPLUmisDq+uSHbOfoVrK8c/ZV2aC3chH7QAnbb5ZLqPlCU
	 FUbEB4RdikmjKASyvP9tHLqAYPVphKj2ZHSZ4OTIQZtGJBL5rOtYr2juLa5Bv9tFPHa5e
	 tSHHtsw6ueH4Xp2pxuVNU0RhOdNrK0Z/YIvOfZOQ8CC2UJFRVeci/tf6zuOuM0fLCU8ej
	 4sjb9N20uhEmHDnEzPabyIn/tSq2Xu7vSRwfiqgEkx9qYHwTX06hp/ArzNcGIW+6txQgr
	 df7elicKtKMrRxGuyOAYMUJ5xdVmBXe2qIStHZs2AsSTotbQfJei8EzBNomMoOIUWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
	b=ck8K+b8Vo9ZUlPwq/MKKJF1CjRjxSLU14MFxj7isdeD5U966Bzoxpv0m/lpxGfOWZq1T
	 noJgXTm/RjI7+2+EBtSJP3t7L+sUF0C5thI18jRdlM2wdZ5nCpwnfk44SnA5JpVHHeqjc
	 IUunJMqkoIvbRumqCn4CfgJlsWTkXbXFqH1g/jC1eqaGKdZFZKcoyzQRTbMEzDOlGtDiV
	 tU0iNp6LPo89/sJgCsR+cMxWblTtCPplJDPaOOYFAERiwJ1lI/9wx51eyfV8MMx0iZGTl
	 UcKG9M1EX0P5QpxGW/ov49Zxepqv4sfgRbUCj6PP3vxVJg7LUG4mGRdU6FP/AWDN4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYEMYvvY;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68205606A32D
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 05:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68205606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYEMYvvY
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92110499585so23693766d6.0
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 21:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658639; x=1798263439; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
        b=SYEMYvvY8FsQUlVYofqiwdzpSgpyyOign4l84o8uRQ2QRv7fAt3vqnjibjxqs9znDv
         XMxbXIhFxhfLV0NNKBeMrRc+tTE9MdY03Gk3m6uAx51AqHVgeV7kTcBxYl5sOSQq3IKN
         x214zmKlPCwQmNhSV7Jt9USetBluF5YubiaQWIbKzqwQHAL7uc6wymOsVTENjEkhbKRP
         PrHDf4/N3pDwP21U159wvJA4k2+6qA/q9VvYcqli/kMR1TA7mgcDZt+sic8J5/2TggvI
         uZZwqh+c40u3jExqI2foN8e9Clbe6ykP3hx/Aia2qhpJoyZLq8P5s+jVlRrwVvd4zRfG
         boSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658639; x=1798263439;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
        b=gqzzcyVwpgEwI9C5ZznSKWfa03l9L7twB5R4WyVrx8Wb5C8cap5Q3EgvarCILAGCbR
         SJX7PzbHrNz/6dN8hGcB8svhd2UkYmWzadT7cVtAY4vCTyYJgIYVPTc7Q2O2Zi5WXYwW
         Y2alk1aBQG8prAlE4AYh4DDQP1f49P9pUQF4WXk/PfBgvg9CgqhSKhQoDA40QXTqWmP3
         b9slsR4g1Gr2u/cBMb5ighQNalkkDqh/5ioQfoOsS+ybAusbScct1MxK3PFaIOAJ68c5
         dYhmaZIGVTlrm75bAuYmTGCdnGnZ8t8aNyGQqh4pBxEPizTSaUU33McD+j0S+CzQbEHp
         9eBg==
X-Gm-Message-State: AB4q+uGKzc15zOlMxeME7fY3S/yJHviCzMNQq1uKI2iu1PijE5AqigwI
	c2CCko/kX0Q3m1YlkX99Eu04LKGDOz4jlw1CGpThLI5amqd8TV0/bOnY5Nlv6g3QR6E=
X-Gm-Gg: AZFdTZfHvlUD2FZAIqM3oXK+6tuVhkg6OPorYL7rqwUmBiRGraOdItx+cKB2r+KS+lE
	DB/yXb7r4ZE/SjL8hHTy0VGW2MwS4f+GdtWd318obBdpnR3rny5EiN8vG8nmDspulSvQt6iYARZ
	Euwb0BcLgTXp+mtDSCpiXaMDi0bjjGd5M5vzK0z5OQOyf6IVzOoWL6YBE2+eKH6+yZA4LDMVSeA
	ZLSH75drmhUTuITsFUC39S9iTVEkKquatABUwJxSFopyJETDyqv0a1/Q3edNkil0MOlmYhVOO4+
	VWzXvBW2YquU5JZm36eHGNE0eC0fZVhfiD/y4DjMFf0IEFz/Qu7k2yqsEq3jPsDt09jip5f4S3y
	fwmLLc+4yrhNgyKUDu9mg4r5LegGHv57IChLsnmFJ5uM5DmAC0YxbtyaDs8OJG6TF7pq8y3Z6dK
	ysi0iy9y7VWJLD4wcohqhc5s75FJv4y84f9PGb+g7oX1CW5zD19efpiwgqGOk9s8cvfz4HYiY9V
	XsWtHiL8eJ/WFEZwCqSauYHURU45s1CFDqOmUU8oBq3K4mbsABbTuBqVGad2ofxRWMxnDpZDxG6
	eKvAsLZ8n9w7jvhA9gEmUzDQqT6FdlcWzCwBnIhF7SOuYioeCjpkWj68NbU1Rd7yhhAt159vt6T
	+r+6fLxe4X1tRP++roZtxR8ZNaT8WpnniTvTrzrspyeBZqeVyuBd+zYwjr48l8NTSszUSfbrK/y
	hqx4XiQQJGhvj9bErJZBfM6k3SsFO57iL2nZASLOX+1vxEdFw7J9Ripulo8Dt36vYi7LMhWYxsm
	uPED2ncQHSD+Gp2P4glPTkl5Q==
X-Received: by 2002:a05:6214:2481:b0:923:e3a2:248c with SMTP id 6a1803df08f44-9246eaf0ae6mr14621636d6.8.1797658639363;
        Fri, 18 Dec 2026 21:37:19 -0800 (PST)
Received: from runnervmee2he.be4t5c4wfqgefddii1kkopyapd.cx.internal.cloudapp.net ([20.80.255.18])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm5310526d6.36.2026.12.18.21.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:37:19 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: unsubscribe
Date: Sat, 19 Dec 2026 05:37:18 +0000
Message-ID: <20261219053658.4001-1-ylh440104@gmail.com>
To: netdev+unsubscribe@vger.kernel.org
Cc: linux-raid@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

unsubscribe
